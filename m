From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: use StateDirectory for state, not home
Date: Sun, 11 Feb 2024 22:56:22 +0000
Message-ID: <288142.rc1485682217@nixpkgs.nixlore.dev>
In-Reply-To: <288142.rc1485678692@nixpkgs.nixlore.dev>
References: <288142@nixpkgs.nixlore.dev> <288142.rc1485678692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288142#discussion_r1485682217
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/colord.nix b/nixos/modules/services/x11/colord.nix
> @@ -26,11 +26,16 @@ in {
>  
>      systemd.packages = [ pkgs.colord ];
>  
> +    systemd.services.colord = {
> +      serviceConfig = {
> +        StateDirectory = "colord";

I tried the following change on a system without `/var/lib/colord` and it still fails the startup: `CdMain: failed to load mapping database: Can't open database: unable to open database file`

```diff
--- a/nixos/modules/services/x11/colord.nix
+++ b/nixos/modules/services/x11/colord.nix
@@ -30,7 +30,6 @@ in {

     users.users.colord = {
       isSystemUser = true;
-      home = "/var/lib/colord";
       group = "colord";
     };

```

My guess is that `StateDirectory` had to be explicitly declared for a service to get write access to it if thinks like `ProtectHome` and `ProtectSystem` are on.
