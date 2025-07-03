From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Thu, 03 Jul 2025 17:14:49 +0000
Message-ID: <406638.rc2183307904@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2183202017@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2183202017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2183307904
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -41,6 +150,263 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +  postFixup =
> +    ''
> +      addAutoPatchelfSearchPath $out/lib
> +      autoPatchelf $out/libexec/xen/bin
> +    ''
> +    # Flask is particularly hard to disable. Even after
> +    # setting the make flags to `n`, it still gets compiled.
> +    # If withFlask is disabled, delete the extra binaries.

Uhh I think we talked briefly with Andrew Cooper from upstream Xen about this, but I can't remember what came of it.

Since it's still here, my guess is that it's a consequence of Xen's very bespoke build system that is difficult to fix.
