From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zgrviewer: 0.9.0 -> 0.10.0
Date: Fri, 20 Jun 2025 18:59:03 +0000
Message-ID: <414075.rc2159527561@nixpkgs.nixlore.dev>
In-Reply-To: <414075.patch.f819e2709af0@nixpkgs.nixlore.dev>
References: <414075@nixpkgs.nixlore.dev> <414075.patch.f819e2709af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414075#discussion_r2159527561
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zg/zgrviewer/package.nix b/pkgs/by-name/zg/zgrviewer/package.nix
> @@ -6,27 +6,33 @@
> [...]
>  
> +    mkdir -p "$out"/{bin,share/java/zvtm/plugins,share/doc/zvtm}
> +    cp *.license.* "$out/share/doc/zvtm"
>      cp -r target/* "$out/share/java/zvtm/"
> -
>      echo '#!${runtimeShell}' > "$out/bin/zgrviewer"
> -    echo "${jre}/bin/java -jar '$out/share/java/zvtm/zgrviewer-${version}.jar' \"\$@\"" >> "$out/bin/zgrviewer"
> +    echo "${jre}/bin/java -jar '$out/share/java/zvtm/zgrviewer-${finalAttrs.version}.jar' \"\$@\"" >> "$out/bin/zgrviewer"

```suggestion
    echo "${lib.getExe jre} -jar '$out/share/java/zvtm/zgrviewer-${finalAttrs.version}.jar' \"\$@\"" >> "$out/bin/zgrviewer"
```
nit
