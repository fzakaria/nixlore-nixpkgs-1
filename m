From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Sat, 16 Mar 2024 15:11:00 +0000
Message-ID: <295946.rc1527186801@nixpkgs.nixlore.dev>
In-Reply-To: <295946.patch.c3001ff145f3@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.patch.c3001ff145f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1527186801
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -35,7 +35,7 @@
>  
>  # Note: the hardening flags are part of the bintools-wrapper, rather than
>  # the cc-wrapper, because a few of them are handled by the linker.
> -, defaultHardeningFlags ? with stdenvNoCC; [
> +, defaultHardeningFlags ? [

Here the `with` could also be moved into the `optional` condition.
