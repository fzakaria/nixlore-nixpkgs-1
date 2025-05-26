From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.7 -> 1.3.13
Date: Mon, 26 May 2025 08:28:27 +0000
Message-ID: <377614.rc2106826657@nixpkgs.nixlore.dev>
In-Reply-To: <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
References: <377614@nixpkgs.nixlore.dev> <377614.patch.415318fedf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377614#discussion_r2106826657
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -75,33 +97,14 @@ clangStdenv.mkDerivation (finalAttrs: {
> [...]
> -    in
> -    ''
> -      sed -i src/ver/CMakeLists.txt -e "s-set(VERSION \".*\")-set(VERSION \"$version\")-"
> -      rm -rf data/strings
> -      cp -r ${strings} data/strings
> -    '';
> +  postPatch = ''
> +    substituteInPlace src/ver/CMakeLists.txt --replace-fail '"1.x-dev"' '"${finalAttrs.version}"'

```suggestion
    substituteInPlace src/ver/CMakeLists.txt \
      --replace-fail '"1.x-dev"' '"${finalAttrs.version}"'
```
