From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synochat: init at 1.2.3-0232
Date: Mon, 10 Nov 2025 22:19:51 +0000
Message-ID: <378881.rc2512162245@nixpkgs.nixlore.dev>
In-Reply-To: <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
References: <378881@nixpkgs.nixlore.dev> <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378881#discussion_r2512162245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synochat/package.nix b/pkgs/by-name/sy/synochat/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    substituteInPlace $out/share/applications/synochat.desktop \
> +      --replace-fail 'Exec="/opt/Synology Chat/synochat"' "Exec=synochat"
> +    # fix the path in the desktop file
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${finalAttrs.binary} $out/bin/synochat \

```suggestion
    makeWrapper $out/opt/Synology\ Chat/synochat $out/bin/synochat \
```
