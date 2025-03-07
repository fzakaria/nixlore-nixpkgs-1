From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: nginx reverse proxy receives connection refused on unstable
Date: Fri, 07 Mar 2025 15:19:20 +0000
Message-ID: <387934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387934
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Connecting to immich via browser and app worked fine after updating a few weeks ago. Now I updated to the latest unstable again, and get a 502 Bad Gateway in the browser. App does not manage to connect as well.

### Steps to reproduce

Relevant config ([full version](https://github.com/ISibboI/nixos-server-setup/blob/c3ddb1f013f7bc942252210f2472ffb265564546/hetzner/configuration.nix)):

```
  services.nginx = {
    enable = true;

    # Use recommended settings
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    # Only allow PFS-enabled ciphers with AES256
    sslCiphers = "AES256+EECDH:AES256+EDH:!aNULL";

    # Add virtual hosts:
    virtualHosts = let
      base = locations: {
        inherit locations;

        forceSSL = true;
        enableACME = true;
        root = "/var/www";
      };
      proxy = port: base {
        "/".proxyPass = "http://localhost:" + toString(port);
      };
    in {
      # Define syncthing.${config.networking.domain} as reverse-proxied service on localhost:8384
      "syncthing.${config.networking.domain}" = proxy 8384 // {
        basicAuthFile = "/var/www/.htpasswd";
      };

      "matrix.${config.networking.domain}" = proxy 8008;

      # Make matrix findable from root domain
      "${config.networking.domain}" = {
        enableACME = true;
        forceSSL = true;
        locations."= /.well-known/matrix/server".extraConfig = mkWellKnown serverConfig;
        locations."= /.well-known/matrix/client".extraConfig = mkWellKnown clientConfig;
      };

      # Element: webinterface for matrix
      "element.${config.networking.domain}" = {
        enableACME = true;
        forceSSL = true;

        root = pkgs.element-web.override {
          conf = {
            default_server_config = clientConfig; # see `clientConfig` from the snippet above.
          };
        };
      };

      # Enable ACME for nextcloud
      "nextcloud.${config.networking.domain}" = {
        enableACME = true;
        forceSSL = true;
      };

      # Gitlab
      "gitlab.${config.networking.domain}" = {
        enableACME = true;
        forceSSL = true;
        root = "/var/www";
        locations."/".proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
      };

      # Immich
      "immich.${config.networking.domain}" = {
        enableACME = true;
        forceSSL = true;
        root = "/var/www";
        # Required to upload large files.
        extraConfig = ''
          proxy_read_timeout 10800s;
          proxy_send_timeout 10800s;
          send_timeout 10800s;
          client_max_body_size 0;
        '';
        locations."/" = {
          proxyPass = "http://localhost:2283";
          proxyWebsockets = true;
        };
      };

      # Forgejo
      "forgejo.${config.networking.domain}" = {
        enableACME = true;
        forceSSL = true;
        root = "/var/www";
        extraConfig = "client_max_body_size 512M;";
        locations."/".proxyPass = "http://unix:/run/forgejo/forgejo.sock";
      };
    };
  };

  services.immich = {
    enable = true;
  };
```

### Expected behaviour

The webinterface is supposed to work normally.

### Screenshots

_No response_

### Relevant log output

```console
Immich (no errors present):
Mar 07 16:58:28 hetzner systemd[1]: Started Immich backend server (Self-hosted photo and video backup solution).
Mar 07 17:01:13 hetzner immich[1130]: Starting api worker
Mar 07 17:01:13 hetzner immich[1130]: Starting microservices worker
Mar 07 17:01:20 hetzner immich[1130]: [Nest] 1130  - 03/07/2025, 5:01:20 PM     LOG [Microservices:EventRepository] Initialized websocket server
Mar 07 17:01:23 hetzner immich[2725]: [Nest] 2725  - 03/07/2025, 5:01:23 PM     LOG [Api:EventRepository] Initialized websocket server

Nginx:
Mar 07 17:05:16 hetzner nginx[2267]: 2025/03/07 17:05:16 [error] 2267#2267: *791 connect() failed (111: Connection refused) while connecting to upstream, client: 2001:..., server: immich.website.com, request: "GET / HTTP/2.0", upstream: "http://127.0.0.1:2283/", host: "immich.website.com"
Mar 07 17:05:16 hetzner nginx[2267]: 2025/03/07 17:05:16 [error] 2267#2267: *791 connect() failed (111: Connection refused) while connecting to upstream, client: 2001:..., server: immich.website.com, request: "GET / HTTP/2.0", upstream: "http://[::1]:2283/", host: "immich.website.com"
Mar 07 17:05:16 hetzner nginx[2267]: 2025/03/07 17:05:16 [error] 2267#2267: *791 no live upstreams while connecting to upstream, client: 2001:..., server: immich.website.com, request: "GET /favicon.ico HTTP/2.0", upstream: "http://localhost/favicon.ico", host: "immich.website.com", referrer: "https://immich.website.com/"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05beta763342.10069ef4cf86`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @Titaniumtown
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387934
