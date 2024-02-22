From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't login as Admin to MediaWiki
Date: Thu, 22 Feb 2024 10:47:30 +0000
Message-ID: <290618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290618
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
MediaWiki installs, and loads, and appears to run properly. But I'm unable to login. I can't figure out how to login. Looking the code below, the install script, the administrator username appears to be "admin".
https://github.com/NixOS/nixpkgs/blob/526d051b128b82ae045a70e5ff1adf8e6dafa560/nixos/modules/services/web-apps/mediawiki.nix#L620

I have modified my code to match that of the MediaWiki test, yet I still cannot login.

```
{ config, pkgs, lib, ... }:

{
  services.mediawiki = {
    enable = true;
    httpd.virtualHost = {
      hostName = "localhost";
      adminAddr = "root@example.com";
    };
    passwordFile = pkgs.writeText "password" "correcthorsebatterystaple";
    name = "Sample Wiki";
    webserver = "nginx";
  };
}
```

I have tried logging in a "admin", "user", and "mediawiki".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install MediaWiki service using test code (above).
2. Attempt to login with "admin" + "correcthorsebatterystaple"
3. Error: Incorrect username or password

### Notify maintainers
@Mic92 @pennae @h7x4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290618
