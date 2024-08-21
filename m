From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 03:31:16 +0000
Message-ID: <336221.rc1724321682@nixpkgs.nixlore.dev>
In-Reply-To: <336221.rc1724297012@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.rc1724297012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724321682
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -10,18 +10,17 @@
> [...]
>    inherit pname;
>    version = "0.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "Nexus-Mods";
>      repo = "NexusMods.App";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

#310373 seems to cover this issue:
> There are many code adopting `finalAttrs` to reuse variables, rather than provide an overridable option. Specifically, using `finalAttrs.version` and `finalAttrs.pname` in `src = ` is incorrect since overriding them will NOT cause it to automatically use the source from new name/version, because the hash literal is still unchanged.

I guess we should continue using `rec` or `let in` for the version.
