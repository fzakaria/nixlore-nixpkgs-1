From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Tue, 08 Jul 2025 08:34:03 +0000
Message-ID: <421200.rc2191848462@nixpkgs.nixlore.dev>
In-Reply-To: <421200.rc2191812730@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.rc2191812730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2191848462
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +

Hi @Prince213 , 

Building jib-cli from source in nixpkgs would require vendoring a complex gradle build with dozens of dependencies and maintaining it. Given the upstream stability of the official binary and the high effort required, using the official prebuilt binary is more practical in this case. 

Please let me know if adding sourceProvenance will make this acceptable or if a source build is strictly required despite the complexity.
