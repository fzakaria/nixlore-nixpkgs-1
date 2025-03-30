From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alda: build from source
Date: Sun, 30 Mar 2025 12:48:36 +0000
Message-ID: <393878.rc2020148550@nixpkgs.nixlore.dev>
In-Reply-To: <393878.patch.e0f88a77fb06@nixpkgs.nixlore.dev>
References: <393878@nixpkgs.nixlore.dev> <393878.patch.e0f88a77fb06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393878#discussion_r2020148550
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
> @@ -1,46 +1,84 @@
> [...]
> -      install -D ${finalAttrs.src_alda} $out/bin/alda
> -      install -D ${finalAttrs.src_player} $out/bin/alda-player
>  
> -      wrapProgram $out/bin/alda --prefix PATH : $out/bin:${binPath}
> -      wrapProgram $out/bin/alda-player --prefix PATH : $out/bin:${binPath}
> +    postInstall = ''
> +      mv $out/bin/client $out/bin/alda
>      '';

Please also add at least:

```
meta = {
  homepage = "https://github.com/alda-lang/alda/tree/master/client";
  license = lib.licenses.epl20;
  broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
};
```
