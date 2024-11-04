From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Mon, 04 Nov 2024 05:09:09 +0000
Message-ID: <353157.rc1827199066@nixpkgs.nixlore.dev>
In-Reply-To: <353157.rc1826597314@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.rc1826597314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1827199066
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "MASM‐compatible assembler";
> +    homepage = "https://github.com/nidud/asmc";
> +    license = lib.licenses.gpl2Only;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isx86 lib.systems.inspect.patterns.isLinux;

`with lib.systems.inspect; patternLogicalAnd patterns.isx86 patterns.isLinux`
