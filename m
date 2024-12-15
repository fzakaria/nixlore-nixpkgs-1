From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2000-cgt: init at 22.6.1.LTS
Date: Sun, 15 Dec 2024 19:24:55 +0000
Message-ID: <359673.rc1885817739@nixpkgs.nixlore.dev>
In-Reply-To: <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev> <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673#discussion_r1885817739
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "cgt_c2000";
> +  version = "22.6.1.LTS";
> +
> +  src = fetchurl {
> +    url = "https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-xqxJ05PLfM/${finalAttrs.version}/ti_${finalAttrs.pname}_${finalAttrs.version}_linux-x64_installer.bin";

pname could be overriden - but that wouldn't change the download URL, right?

```suggestion
    url = "https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-xqxJ05PLfM/${finalAttrs.version}/ti_cgt_c2000_${finalAttrs.version}_linux-x64_installer.bin";
```
