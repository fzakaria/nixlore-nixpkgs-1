From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lessc: repackage with buildNpmPackage
Date: Wed, 03 Jul 2024 13:32:40 +0000
Message-ID: <323705.rc1664202169@nixpkgs.nixlore.dev>
In-Reply-To: <323705@nixpkgs.nixlore.dev>
References: <323705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323705#discussion_r1664202169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less-css/wrapper/default.nix b/pkgs/by-name/le/less-css/wrapper/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "less-css-with-plugins";
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +
> +    exe_name="$(basename "${lib.getExe less-css}")"
> +    makeWrapper "${lib.getExe less-css}" "$out/bin/$exe_name" \

```suggestion
    makeWrapper "${lib.getExe less-css}" "$out/bin/${less-css.meta.mainProgram}" \
```
