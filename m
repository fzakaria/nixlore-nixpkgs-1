From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-haskell.nix: add jobs for cross compiled GHCs
Date: Fri, 20 Sep 2024 04:19:14 +0000
Message-ID: <343012.rc1767924871@nixpkgs.nixlore.dev>
In-Reply-To: <343012.patch.3110e34838ba@nixpkgs.nixlore.dev>
References: <343012@nixpkgs.nixlore.dev> <343012.patch.3110e34838ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343012#discussion_r1767924871
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # not need to know binutils' BINDIR at all. It's an absolute path
>      # where libraries are stored.
>      ./plugins-no-BINDIR.patch
> -  ] ++ lib.optionals buildPlatform.isDarwin [
> +  ] ++ lib.optionals hostPlatform.isDarwin [

This patch could be applied unconditionally, but otherwise the Darwin changes lgtm.
