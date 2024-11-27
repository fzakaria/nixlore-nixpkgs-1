From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2000-cgt: init at 22.6.1.LTS
Date: Wed, 27 Nov 2024 21:45:16 +0000
Message-ID: <359673.rc1861275084@nixpkgs.nixlore.dev>
In-Reply-To: <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev> <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673#discussion_r1861275084
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pname = "cgt_c2000";
> +    version = "22.6.1.LTS";
> +
> +    filename = "ti_${pname}_${version}_linux-x64_installer.bin";
> +
> +    src = builtins.fetchurl {
> +      url = "https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-xqxJ05PLfM/${version}/${filename}";
> +      sha256 = "sha256:1nikmcgja2i22qk4alclfqiaqxwc7k0m9hwl5pviiv43bivb3rw7";

Use SRI hashes (convert via `nix hash convert --hash-algo sha256`)
```suggestion
      hash = "sha256-h+exdlyD7Bj3LZTDVME8jHesInaUUUUmFiIKJR+rM9o=";
```
