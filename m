From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 03:51:07 +0000
Message-ID: <336221.rc1724337281@nixpkgs.nixlore.dev>
In-Reply-To: <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724337281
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


EDIT: this **may not be relevant** depending on how we resolve https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724297012

---

Would it be better to set `version` in a let-block rather than use `rec`?

I think with nixfmt it could end up kinda messy having a let block just for the one variable though.

```nix
  pname ? "nexusmods-app",
}:
let
  version = "0.4.1";
in
buildDotnetModule (finalAttrs: {
  inherit pname version;

```

I'm not sure whether the update script can bump the version when defined like this, either.
