From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcomet: init at 2.10.0
Date: Sat, 19 Oct 2024 08:25:27 +0000
Message-ID: <344824.rc1807244228@nixpkgs.nixlore.dev>
In-Reply-To: <344824.patch.a9c9efc92238@nixpkgs.nixlore.dev>
References: <344824@nixpkgs.nixlore.dev> <344824.patch.a9c9efc92238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344824#discussion_r1807244228
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    homepage = "https://www.bitcomet.com";
> +    description = "Free BitTorrent download client";
> +    mainProgram = "bitcomet";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    platforms = with lib.platforms; linux ++ darwin;
> +    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);

```suggestion
    platforms = [ "x86_64-linux" ];
```
