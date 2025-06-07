From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 15:43:25 +0000
Message-ID: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Setting  `nginx.enable = true;` also enables `recommendedProxySettings` inside the HTTP block of nginx. This adds the option `proxy_set_header        X-Forwarded-Proto $scheme;` to the location block of "/" in the nginx config file. I did not configure HTTPS here as I am using another reverse proxy that talks to this nginx via HTTP (secured otherwise).

Nginx now discards the `X-Forwarded-Proto` header from my reverse proxy and falsely replaces the value as "http". This in turn triggers the CSRF error as the protocol is part of the check. The Django variable `CSRF_TRUSTED_ORIGINS` contains my domains including the `https://`,

### Steps to reproduce
```
  systemd.services.ssh-port-forwarding_to_proxy = {
     enable = true;
     wantedBy = [ "multi-user.target" ];
     serviceConfig = {
        ExecStart = "${pkgs.openssh}/bin/ssh ssh-port-forwarding@server.domain1.com -TNnqakx -o \"TCPKeepAlive yes\" -o \"ServerAliveInterval 5\" -o \"ServerAliveCountMax 3\" -o \"ExitOnForwardFailure yes\" -R '1234:localhost:80'
        Restart = "always";
        RestartSec = 30;
     };
  };


  services.pretalx = {
     enable = true;
     nginx.enable = true;
     nginx.domain = "talks.domain1.com talks.domain2.com";
     settings = {
        site.url = "https://talks.domain1.com;
        mail.from = "noreply@domain1.com";
     };
     plugins = with config.services.pretalx.package.plugins; [
        pages
     ];
  };
```
Reverse proxy:
```
        location / {
                ### Set headers ####
                proxy_set_header        Accept-Encoding   "";
                proxy_set_header        Host            $host;
                proxy_set_header        X-Real-IP       $remote_addr;
                proxy_set_header        X-Real-Port     $remote_port;
                proxy_set_header        X-Forwarded-For $proxy_add_x_forwarded_for;

                ## Most PHP, Python, Rails, Java App can use this header ###
                proxy_set_header        X-Forwarded-Proto $scheme;

                proxy_pass             http://127.0.0.1:1234;
        }
```
Access https://talks.domain2.com/<eventname>/login/ and send the login form.

### Expected behaviour

If used via HTTP intentionally, it shoud be possible to allow these requests. Extending CSRF_TRUSTED_ORIGINS may be an option.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Currently I have the following workaround in place:
```
  services.nginx.virtualHosts.${config.services.pretalx.nginx.domain}.locations."/" = {
    recommendedProxySettings = false;
    extraConfig = ''
      proxy_set_header        Host $host;
      proxy_set_header        X-Real-IP $remote_addr;
      proxy_set_header        X-Forwarded-For $proxy_add_x_forwarded_for;
      proxy_set_header        X-Forwarded-Proto https;
      proxy_set_header        X-Forwarded-Scheme https;
      proxy_set_header        X-Forwarded-Host $host;
      proxy_set_header        X-Forwarded-Server $host;
    '';
  };
```
I know that his is a bad idea if the service can also be accessed locally because it fakes https even for operations that would otherwise be rejected due to security concerns.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-4-pve, NixOS, 25.05 (Warbler), 25.05.803471.4792576cb003`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/wgarwr2y1718k6vn82jw5jnh98h895j6-nixos-25.05/nixos`

### Notify maintainers

@mweinelt @astro @SuperSandro2000 @tanneberger @gshipunov
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414776
