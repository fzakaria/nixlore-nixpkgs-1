From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.buildEnv: support extending NIX_PYTHONPATH
Date: Thu, 08 Aug 2024 12:03:46 +0000
Message-ID: <261801.rc1709336181@nixpkgs.nixlore.dev>
In-Reply-To: <261801.patch.2c5f9e6ea388@nixpkgs.nixlore.dev>
References: <261801@nixpkgs.nixlore.dev> <261801.patch.2c5f9e6ea388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261801#discussion_r1709336181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -42,7 +42,7 @@ let
>              if [ -f "$prg" ]; then
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
> +                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --prefix NIX_PYTHONPATH : ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}

```suggestion
                makeWrapper "$path/bin/$prg" "$out/bin/$prg" \
                  --set NIX_PYTHONPREFIX "$out" \
                  --set NIX_PYTHONEXECUTABLE ${pythonExecutable} \
                  --prefix NIX_PYTHONPATH : ${pythonPath} \
                  ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} \
                  ${lib.concatStringsSep " " makeWrapperArgs}
```
