From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: 6.5.2 (2023.5.310801) -> 2024.3.191333 & refactor
Date: Sat, 30 Mar 2024 20:34:08 +0000
Message-ID: <300154.rc1545493231@nixpkgs.nixlore.dev>
In-Reply-To: <300154.patch.37f758195529@nixpkgs.nixlore.dev>
References: <300154@nixpkgs.nixlore.dev> <300154.patch.37f758195529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300154#discussion_r1545493231
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
> @@ -1,5 +1,41 @@
> [...]
> +    aarch64-darwin = {
> +      url = "https://api.k8slens.dev/binaries/Lens-${version}-latest-arm64.dmg";
> +      hash = "sha256-hhd8MnwKWpvG7UebkeEoztS45SJVnpvvJ9Zy+y5swik=";
> +    };
> +  };
> +
> +  src = fetchurl {
> +    inherit (sources.${stdenv.system}) url hash;

```suggestion
    inherit (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")) url hash;
```
