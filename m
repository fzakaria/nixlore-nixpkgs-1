From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Sat, 13 Apr 2024 14:29:30 +0000
Message-ID: <297572.rc1564066004@nixpkgs.nixlore.dev>
In-Reply-To: <297572.rc1562101112@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.rc1562101112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1564066004
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    makeWrapper ${lib.getExe' renpy "renpy"} $out/bin/${finalAttrs.meta.mainProgram} \
> +      --add-flags ${finalAttrs.src} --add-flags run
> +    install -D $src/web-icon.png $out/share/icons/hicolor/512x512/apps/${finalAttrs.meta.mainProgram}.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

i added `meta.platforms`
