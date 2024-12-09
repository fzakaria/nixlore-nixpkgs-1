From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Mon, 09 Dec 2024 19:44:01 +0000
Message-ID: <351933.rc1876622615@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1876622615
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = {
> +    description = "Open-source, multilingual text-to-speech synthesis system written in pure Java";
> +    homepage = "https://marytts.github.io/";
> +    license = lib.licenses.lgpl3Only;
> +    inherit (jdk.meta) platforms;
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    mainProgram = "marytts-server";

Nitpick: specify `meta.sourceProvenance` explicitly, because the Gradle hook pulls in precompiled JARs.

```suggestion
    mainProgram = "marytts-server";
    sourceProvenance = with lib.sourceTypes [
      fromSource
      binaryBytecode # Gradle dependencies
    ];
```
