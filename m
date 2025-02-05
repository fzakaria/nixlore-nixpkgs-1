From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microcodeAmd-platomav: init at 0-unstable-2025-04-13
Date: Wed, 05 Feb 2025 14:14:30 +0000
Message-ID: <336331.rc1943020812@nixpkgs.nixlore.dev>
In-Reply-To: <336331.patch.11dc1082c455@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev> <336331.patch.11dc1082c455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331#discussion_r1943020812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcodeAmd-platomav/package.nix b/pkgs/by-name/mi/microcodeAmd-platomav/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      mkdir -p kernel/x86/microcode
> +      find ./ -name microcode_amd\*.bin -print0 | sort -z |\
> +        xargs -0 -I{} sh -c 'cat {} >> kernel/x86/microcode/AuthenticAMD.bin'
> +
> +      runHook postBuild
> +    '';
> +
> +  # Same as microcodeAmd package

Why not inherit it from there?
