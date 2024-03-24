From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Sun, 24 Mar 2024 00:58:43 +0000
Message-ID: <298042.rc1536716360@nixpkgs.nixlore.dev>
In-Reply-To: <298042.patch.321f34088522@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.patch.321f34088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1536716360
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -1,214 +1,14 @@
> [...]
> +      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_arm64.deb";
> +      hash = "sha256-5/tFuPuvk5fr7/ZKhFLLlikh8GnZaSHF9l0XU+0x2DA=";
> +    } else callPackage /generic.nix { } rec {
> +      pname = "brave";
> +      version = "1.64.109";
> +      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
> +      hash = "sha256-36igba0U3p8i7t91RxeG6PqlKYyHDDlj295ICcYmCNc=";
> +    };

```suggestion
    } else throw "Unsupported platform."; 
```

Since Nixpkgs requires an else for each if.
