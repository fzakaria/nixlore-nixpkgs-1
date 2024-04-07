From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: init at 0.8.5
Date: Sun, 07 Apr 2024 12:12:10 +0000
Message-ID: <302285.rc1554955401@nixpkgs.nixlore.dev>
In-Reply-To: <302285.patch.cc73232c885f@nixpkgs.nixlore.dev>
References: <302285@nixpkgs.nixlore.dev> <302285.patch.cc73232c885f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302285#discussion_r1554955401
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    url = "https://github.com/kcl-lang/cli/releases/download/v${version}/kcl-v${version}-linux-arm64.tar.gz";
> +    sha256 = "0f489d2a85c041a36c804cc1026bb5d705059067bdfc895bc288a2293cf87ca0";
> +  } else if stdenv.isLinux && stdenv.isx86_64 then fetchurl {
> +    url = "https://github.com/kcl-lang/cli/releases/download/v${version}/kcl-v${version}-linux-amd64.tar.gz";
> +    sha256 = "9a86ef943ca7df1a21801fb91be8092d04835d1d555c146da89c1149d33a4c42";
> +  } else throw "Unsupported platform";
> +
> +  unpackPhase = "tar -xzf $src";

```suggestion
```

Unpacking TAR files should happen by default: https://nixos.org/manual/nixpkgs/stable/#tar-files
