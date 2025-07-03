From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Thu, 03 Jul 2025 16:31:47 +0000
Message-ID: <406638.rc2183221264@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2183201579@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2183201579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2183221264
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -41,6 +150,263 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +
> +    # We also need to wrap pygrub, which lies in $out/libexec/xen/bin.
> +    + ''
> +      wrapPythonProgramsIn "$out/libexec/xen/bin" "$out $pythonPath"
> +    ''
> +
> +    # Fix shebangs in Xen's various scripts.
> +    # TODO: Patch the individual calls instead.

Handling with https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2183216876

When I first refactored Xen, I did not know how to use `replaceVars` inside a `.patch` file.
