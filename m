From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 14:30:35 +0000
Message-ID: <355785.rc1842322853@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842322853
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    install -Dm111 ${izzy}/bin/izzy "$out/share/porn-vault/izzy"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/porn-vault" \
> +      --prefix PATH : "${izzy}/bin:${ffmpeg}/bin:${imagemagick}/bin"

This could help with maintainablity, see https://noogle.dev/f/lib/makeBinPath
```suggestion
      --prefix PATH : "${lib.makeBinPath [izzy ffmpeg imagemagick]}"
```
