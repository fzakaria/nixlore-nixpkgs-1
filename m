From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: improvements to derivation (no rebuild)
Date: Tue, 22 Jul 2025 22:57:31 +0000
Message-ID: <417564.rc2223978899@nixpkgs.nixlore.dev>
In-Reply-To: <417564.rc2187409298@nixpkgs.nixlore.dev>
References: <417564@nixpkgs.nixlore.dev> <417564.rc2187409298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417564#discussion_r2223978899
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -74,6 +74,8 @@ lib.warnIf (withDocs != null)
>      patchFlags = [ "-p0" ];
>  
>      patches = upstreamPatches ++ [
> +      # enable PGRP_PIPE when building on recent kernels as well
> +      # https://github.com/NixOS/nixpkgs/pull/77196

Oh yeah, turns out it's not upstreamed. I updated the comment correspondingly with some more info
