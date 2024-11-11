From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Mon, 11 Nov 2024 12:03:50 +0000
Message-ID: <328519.rc1836567545@nixpkgs.nixlore.dev>
In-Reply-To: <328519.patch.214032e12172@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.patch.214032e12172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1836567545
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +          "aarch64" = "arm64";
> +          "x86_64" = "amd64";
> +        }
> +        .${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
> +
> +      goos = platform.parsed.kernel.name;
> +    in
> +    builtins.fetchurl {

Please use normal fetchurl instead
