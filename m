From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sun, 06 Jul 2025 03:26:47 +0000
Message-ID: <406638.rc2187942326@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2187770454@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2187770454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2187942326
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -36,11 +222,228 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +      ocamlPackages.findlib
> +      ocamlPackages.ocaml
> +    ]
> +    ++ (with python3Packages; [
> +      python
> +      setuptools
> +      wrapPython
> +    ]);

I'm not sure. I don't think so; since `wrapPython` also includes a shell hook.
