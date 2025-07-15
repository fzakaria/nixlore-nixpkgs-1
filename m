From: "ndarilek" <ndarilek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: nextcloud-setup/networking circular dependency
Date: Tue, 15 Jul 2025 13:03:35 +0000
Message-ID: <425417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425417
X-GitHub-Login: ndarilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

nextcloud-setup.service:
1. Requires the network to be up, and blocks successful startup if it isn't.
2. Requires network connectivity in some instances (E.g. remote LDAP/database.)
3. Because it requires network connectivity and blocks system/container startup, networking never comes up in the container, thus nextcloud-setup can't connect to complete any networking startup tasks.

I encountered this when upgrading to 25.05. Nextcloud is running in a container with the database/LDAP server on the host. Now whenever I do an upgrade, I have to:
1. Disable/mask nextcloud-setup.
2. Rebuild my system and connect to the container manually.
3. Manually run the Nextcloud update.
4. Re-enable nextcloud-setup and rebuild my configuration.

This morning I entirely disabled nextcloud-setup so now my upgrade process is a bit simpler--rather than manually running the update I can simply start nextcloud-setup then disable maintenance mode when it finishes, but ideally nextcloud-setup can be configured to start *after* networking is up so any remote services can be reached.

### Steps to reproduce

Here is my Nextcloud container source. This is for the module that didn't work, with comments for how to perform the upgrade:

```
{
  services.postgresql = {
    ensureDatabases = [ "nextcloud" ];
    ensureUsers = [
      {
        name = "nextcloud";
        ensureDBOwnership = true;
      }
    ];
  };

  containers.nextcloud = {
    autoStart = true;
    privateNetwork = true;
    hostAddress = "192.168.0.1";
    localAddress = "192.168.0.3";
    config =
      {
        config,
        pkgs,
        lib,
        ...
      }:
      {
        environment.etc."nextcloud-admin-pass".text = "admin";
        nixpkgs.config.allowUnfree = true;
        services = {
          nextcloud = {
            enable = true;
            hostName = "nextcloud.example.com";
            package = pkgs.nextcloud31;
            configureRedis = true;
            maxUploadSize = "16G";
            notify_push = {
              enable = true;
              bendDomainToLocalhost = true;
            };
            webfinger = true;
            settings = {
              overwriteprotocol = "https";
              trusted_proxies = [
                "192.168.0.1"
              ];
              default_phone_region = "US";
              # loglevel = 0;
            };
            config = {
              dbtype = "pgsql";
              dbhost = "/run/postgresql";
              adminpassFile = "/etc/nextcloud-admin-pass";
            };
            phpOptions."opcache.interned_strings_buffer" = "23";
          };
          resolved.enable = true;
        };
        # IMPORTANT: Nextcloud container startup workaround
        # The nextcloud-setup service blocks container startup when it needs to perform upgrades,
        # creating a circular dependency: the network can't be configured until the container is ready,
        # but the container can't be ready without network access for the upgrade.
        # 
        # To upgrade Nextcloud when changing major versions:
        # 1. Uncomment the lines below to disable nextcloud-setup
        # 2. Run: nixos-rebuild switch
        # 3. Run: nixos-container run nextcloud -- nextcloud-occ upgrade
        # 4. Run: nixos-container run nextcloud -- nextcloud-occ maintenance:mode --off
        # 5. Comment out the lines below again
        # 6. Run: nixos-rebuild switch
        #
        # systemd.services.nextcloud-setup = {
        #   enable = false;
        # };
        programs.nix-ld.enable = true;
        networking = {
          firewall.allowedTCPPorts = [ 80 ];
          useHostResolvConf = lib.mkForce false;
        };
        # virtualisation.docker.enable = true;
        # users.users.nextcloud.extraGroups = [ "docker" ];
        environment.systemPackages = with pkgs; [
          poppler_utils
          # (pkgs.writeScriptBin "occ" ''
          #   #!${pkgs.bash}/bin/bash
          #   exec nextcloud-occ "$@"
          # '')
        ];
        programs.java.binfmt = true;
        system.stateVersion = "24.11";
      };
    # https://discourse.nixos.org/t/podman-docker-in-nixos-container-ideally-in-unprivileged-one/22909/12
    # additionalCapabilities = [
    # ''all" --system-call-filter="add_key keyctl bpf" --capability="all''
    # ];
    bindMounts = {
      "/run/postgresql" = {
        hostPath = "/run/postgresql";
      };
    };
  };

  services.caddy.virtualHosts."nextcloud.example.com".extraConfig = ''
    reverse_proxy nextcloud
    header Strict-Transport-Security max-age=31536000;
  '';

  services.caddy.virtualHosts."collabora.example.com".extraConfig = ''
    reverse_proxy nextcloud:9980
  '';
}
```



### Expected behaviour

I should be able to automatically upgrade between minor versions, or between consecutive major versions, as documented by Nextcloud and Nix.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.20250713.dfcd5b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/zk8v61cpk1wprp9ld5ayc1g5fq4pdkwv-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/425417
