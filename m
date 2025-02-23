From: "shimunn" <shimunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeda: init at 6.5.46
Date: Sun, 23 Feb 2025 10:58:15 +0000
Message-ID: <378880.rc1966741801@nixpkgs.nixlore.dev>
In-Reply-To: <378880.rc1966552198@nixpkgs.nixlore.dev>
References: <378880@nixpkgs.nixlore.dev> <378880.rc1966552198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378880#discussion_r1966741801
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeda/package.nix b/pkgs/by-name/ea/easyeda/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}:$out/opt/easyeda \
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
> +  '';
> +
> +  meta = {
> +    description = "EasyEDA Std Edition";
> +    homepage = "https://easyeda.com/";
> +    changelog = "https://easyeda.com/page/update-record";

```
 NIXPKGS_ALLOW_UNFREE=1 nix eval .#easyeda.meta.changelog --impure
"https://easyeda.com/page/update-record-v6.5"
```
