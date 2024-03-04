From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudrecon: init at 1.0.3
Date: Mon, 04 Mar 2024 15:56:25 +0000
Message-ID: <284581.rc1511392912@nixpkgs.nixlore.dev>
In-Reply-To: <284581.rc1469094357@nixpkgs.nixlore.dev>
References: <284581@nixpkgs.nixlore.dev> <284581.rc1469094357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284581#discussion_r1511392912
X-GitHub-Login: fabaff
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

Help output uses lower-case. Let's see what upstream decides.
