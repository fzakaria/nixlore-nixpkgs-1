From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Wed, 12 Feb 2025 09:57:00 +0000
Message-ID: <381255.rc1952329406@nixpkgs.nixlore.dev>
In-Reply-To: <381255.patch.a906a22734bb@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev> <381255.patch.a906a22734bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#discussion_r1952329406
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "uFBT is a cross-platform tool for building applications for Flipper Zero. It is a simplified version of Flipper Build Tool (FBT).";
> +    mainProgram = "ufbt";
> +    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ CodeRadu ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "uFBT is a cross-platform tool for building applications for Flipper Zero. It is a simplified version of Flipper Build Tool (FBT).";
    mainProgram = "ufbt";
    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
    license = licenses.gpl3Only;
    maintainers = with lib.maintainers; [ CodeRadu ];
    platforms = lib.platforms.linux;
  };
```
Also please change the description to fit https://nixos.org/manual/nixpkgs/stable/#var-meta-description
