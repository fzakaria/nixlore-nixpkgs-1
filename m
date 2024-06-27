From: "Talleyrand-34" <Talleyrand-34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JItsi instance built and running but unexpected behaviour on runtime
Date: Thu, 27 Jun 2024 14:30:30 +0000
Message-ID: <322930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322930
X-GitHub-Login: Talleyrand-34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the config on the tutorial plus revising jitsi module. The  videocalls drop when a second user enters it.
- The service is built correctly
- The instance works perfectly on init
- At runtime it cannot connect two users to the same call

### Steps To Reproduce
Steps to reproduce the behavior:
- run module conf
 ```nix
flake.nix
  inputs = {
    #both fail
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    #nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-24.05";
  };
```
 ```nix
  {
  services.jitsi-meet = {
    enable = true;
    hostName = "meet.domain.com"; # change this to your domain
    #prosody.enable = false;
  };

  services.jitsi-videobridge.openFirewall = true;
  services.jitsi-videobridge.enable = true;
  services.jitsi-meet.videobridge.enable = true;

  security.acme = {
    acceptTerms = true; # ensure that you have read the subscriber agreement (https://letsencrypt.org/repository/)
    defaults.email = "user@mail.com"; # change this to your email address
  };

  networking.firewall.allowedTCPPorts = [ 80 443];
  networking.firewall.allowedUDPPorts = [ 10000];
}

  ``` 

- nixos-rebuild test --flake /path#flakename
- 
### Expected behavior
Videocalls working

### Additional context
Add any other context about the problem here.

### Notify maintainers

@cleeyv
@ryantm
@lassulus
@yayayayaka
@asymmetric

### Metadata


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74, NixOS, 24.11 (Vicuna), 24.11.20240624.2893f56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.3`
 - channels(root): `"nixos-23.11pre-git"`
 - nixpkgs: `/nix/store/bi5zxc0v5g6ylygdwyqzh280sccg3ykb-source`
```

---
### Resources
https://summer.nixos.org/blog/deploying-simple-jitsi-meet-server/
https://nixos.org/manual/nixos/stable/#module-services-jitsi-meet

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322930
