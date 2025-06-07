From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-mcp-server: init at 0.2.2
Date: Sat, 07 Jun 2025 06:49:21 +0000
Message-ID: <414579.rc2133472546@nixpkgs.nixlore.dev>
In-Reply-To: <414579.patch.258051955b50@nixpkgs.nixlore.dev>
References: <414579@nixpkgs.nixlore.dev> <414579.patch.258051955b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414579#discussion_r2133472546
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rm -rf ./e2e
> +    sed -i '/^test-e2e:/,/^\t.*e2e$/d' Makefile
> +  '';
> +
> +  vendorHash =
> +    if stdenv.isAarch64 then
> +      "sha256-QQjzJJhF50K6DuYWSobt/WX2g02xWOVzc/MoE876xTw="
> +    else

I dont have an Apple device to build the package on, im going to integrate better error handling for those devices.
