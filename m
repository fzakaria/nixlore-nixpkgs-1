From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudrecon: init at 1.0.3
Date: Mon, 29 Jan 2024 05:32:24 +0000
Message-ID: <284581.rc1469094357@nixpkgs.nixlore.dev>
In-Reply-To: <284581.patch.4917ed47a264@nixpkgs.nixlore.dev>
References: <284581@nixpkgs.nixlore.dev> <284581.patch.4917ed47a264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284581#discussion_r1469094357
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudrecon/package.nix b/pkgs/by-name/cl/cloudrecon/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
> +    mv $out/bin/CloudRecon $out/bin/$pname

Shouldn't we use the filename upstream uses?
