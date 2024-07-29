From: "nixupp" <nixupp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea does not include `git-upload-pack`
Date: Mon, 29 Jul 2024 15:43:35 +0000
Message-ID: <330885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330885
X-GitHub-Login: nixupp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I installed and configured gitea I noticed that I could not clone the repo using ssh.
```
$ git clone gitea@host:3000/repo.git
Cloning into 'repo'...
bash: line 1: git-upload-pack: command not found
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install gitea with my config
2. Add a user with ssh acces to gitea, create empty repo
3. Try to clone repo through ssh

### Expected behavior
Repo clones.

### Additional context
My config file is below:
```nix
{ config, pkgs, ... }:
let
  httpPort = 3000; # default is 3000
  sshPort = 22;
in
{
  services.gitea = { enable = true;
    appName = "myName";
    stateDir = "/path/to/dir";
    settings = {
      server = {
        HTTP_PORT = httpPort;
        SSH_PORT = sshPort;
      };
    };
  };

  networking.firewall = {
    allowedTCPPorts = [ httpPort sshPort ];
  };
}
```
### Fix
Adding 
```
  environment.systemPackages = with pkgs; [
    git
  ];
```
to the recipe fixed the problem
### Notify maintainers
@Ma27 @techknowlogick @SuperSandro2000 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.05 (Uakari), 24.05.3346.8c5066250910`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330885
