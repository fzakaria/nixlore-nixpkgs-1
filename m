From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 18:19:05 +0000
Message-ID: <353157.rc1826631901@nixpkgs.nixlore.dev>
In-Reply-To: <353157.rc1826605233@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.rc1826605233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826631901
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "MASM‐compatible assembler";
> +    homepage = "https://github.com/nidud/asmc";
> +    changelog = "https://github.com/nidud/asmc/blob/${finalAttrs.src.rev}/source/asmc/history.txt";
> +    license = lib.licenses.gpl2Only;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

Oh… So the `gas/*` stuff it uses for bootstrap is just a pre‐translated version of the sources?

That would be unfortunate but not in itself a showstopper, but the Open Watcom licence is definitely not compatible with the GPL, so I have lost my faith. We probably shouldn’t add this package at all.

I am increasingly minded to just disable the assembly code in `_7zz`, this is silly.
