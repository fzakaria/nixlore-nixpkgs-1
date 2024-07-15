From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_6_10: init at 6.10
Date: Mon, 15 Jul 2024 09:16:38 +0000
Message-ID: <327275.rc1677532172@nixpkgs.nixlore.dev>
In-Reply-To: <327275.rc1677524959@nixpkgs.nixlore.dev>
References: <327275@nixpkgs.nixlore.dev> <327275.rc1677524959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327275#discussion_r1677532172
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -60,6 +61,15 @@ stdenv.mkDerivation {
>  
>    inherit (kernel) src;
>  
> +  patches = lib.optionals (lib.versionAtLeast kernel.version "6.10") [
> +    # Revert patch that breaks build horribly.

Wonderful!

> Applied both to perf-tools-next, thanks!

Is it possible to backport those rather than revert?
