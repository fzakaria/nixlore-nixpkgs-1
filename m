From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sun, 06 Jul 2025 03:28:34 +0000
Message-ID: <406638.rc2187942622@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2187771600@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2187771600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2187942622
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -36,11 +222,228 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +      "PREFIX=$(out)"
> +      "BASH_COMPLETION_DIR=$(PREFIX)/share/bash-completion/completions"
> +
> +      "XEN_WHOAMI=${finalAttrs.pname}"
> +      "XEN_DOMAIN=${finalAttrs.vendor}"
> +
> +      "GIT=${getExe' coreutils "false"}"
> +      "WGET=${getExe' coreutils "false"}"

Xen's build system will want to download fresh sources from the internet. This prevents it from doing so.
