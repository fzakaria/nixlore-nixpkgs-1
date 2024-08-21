From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 10:26:14 +0000
Message-ID: <336221.rc1724819975@nixpkgs.nixlore.dev>
In-Reply-To: <336221.rc1724337281@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.rc1724337281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724819975
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -10,11 +10,10 @@
> [...]
> -  nexusmods-app,
>    runCommand,
>    pname ? "nexusmods-app",
>  }:
> -buildDotnetModule rec {
> +buildDotnetModule (finalAttrs: rec {
>    inherit pname;
>    version = "0.4.1";

I wouldn't call `rec` an advanced feature, but I agree it can be less obvious than reading a `let-in` block.

As for `finalAttrs`, that serves a different purpose to the other two; namely it makes `overrideAttrs` work correctly.
