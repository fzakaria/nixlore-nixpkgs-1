From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: cleanup
Date: Mon, 18 Mar 2024 16:05:57 +0000
Message-ID: <296921.rc1528847821@nixpkgs.nixlore.dev>
In-Reply-To: <296921.patch.93aba53a0841@nixpkgs.nixlore.dev>
References: <296921@nixpkgs.nixlore.dev> <296921.patch.93aba53a0841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296921#discussion_r1528847821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/engelsystem/default.nix b/pkgs/servers/web-apps/engelsystem/default.nix
> @@ -30,7 +32,7 @@ stdenv.mkDerivation rec {
>  
>      echo $(command -v php)
>      # The patchShebangAuto function always used the php without extensions, so path the shebang manually
> -    sed -i -e "1 s|.*|#\!${phpExt}/bin/php|" "$out/share/engelsystem/bin/migrate"
> +    sed -i -e "1 s|.*|#\!${php}/bin/php|" "$out/share/engelsystem/bin/migrate"

```suggestion
    sed -i -e "1 s|.*|#\!${lib.getExe php}|" "$out/share/engelsystem/bin/migrate"
```
