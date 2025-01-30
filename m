From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mympd: fix cross build
Date: Thu, 30 Jan 2025 08:22:29 +0000
Message-ID: <377747.rc1935187712@nixpkgs.nixlore.dev>
In-Reply-To: <377747.patch.a77dfb62fe74@nixpkgs.nixlore.dev>
References: <377747@nixpkgs.nixlore.dev> <377747.patch.a77dfb62fe74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377747#discussion_r1935187712
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
>      gzip
>      perl
>      jq
> +    lua5_3 # luac is needed for cross builds

Hmm I tried to figure out locally if we might as well remove `lua5_3` from the `buildInputs`, and I'm not sure. I noticed that it doesn't retain references to Lua, and that without `lua5_3` in the `buildInputs` both running `mympd` from the CLI works, and also the `passthru.test` works.

What do you think?
