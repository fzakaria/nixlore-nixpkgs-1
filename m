From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: 1.8.7 -> 1.8.9
Date: Tue, 02 Apr 2024 15:29:55 +0000
Message-ID: <297439.rc1548115069@nixpkgs.nixlore.dev>
In-Reply-To: <297439.rc1546080906@nixpkgs.nixlore.dev>
References: <297439@nixpkgs.nixlore.dev> <297439.rc1546080906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297439#discussion_r1548115069
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
> @@ -1,26 +1,26 @@
>  { lib
>  , fetchFromGitHub
>  , symlinkJoin
> -, buildGoModule
> +, buildGo122Module

Tested in master:

```
nix-repl> pkgs = legacyPackages.x86_64-linux

nix-repl> pkgs.buildGoModule == pkgs.buildGo122Module 
true

nix-repl> pkgs.buildGoModule == pkgs.buildGo121Module 
false
```

Maybe the author is on an older fork.
