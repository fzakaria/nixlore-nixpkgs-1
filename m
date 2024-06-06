From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: init at 37.393.0
Date: Thu, 06 Jun 2024 14:41:14 +0000
Message-ID: <317764.rc1629683886@nixpkgs.nixlore.dev>
In-Reply-To: <317764.patch.5e97bc3b0a78@nixpkgs.nixlore.dev>
References: <317764@nixpkgs.nixlore.dev> <317764.patch.5e97bc3b0a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317764#discussion_r1629683886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib/node_modules/renovate}
> +    cp -r dist node_modules package.json $out/lib/node_modules/renovate
> +
> +    makeWrapper "${nodejs}/bin/node" "$out/bin/renovate" \
> +      --add-flags "$out/lib/node_modules/renovate/dist/renovate.js"
> +    makeWrapper "${nodejs}/bin/node" "$out/bin/config-validator" \

```suggestion
    makeWrapper "${lib.getExe nodejs}" "$out/bin/renovate" \
      --add-flags "$out/lib/node_modules/renovate/dist/renovate.js"
    makeWrapper "${lib.getExe nodejs}" "$out/bin/config-validator" \
```
