From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neocmakelsp: add darwin support
Date: Sat, 06 Jul 2024 14:53:58 +0000
Message-ID: <313409.rc1667378196@nixpkgs.nixlore.dev>
In-Reply-To: <313409.patch.c84934f2cf3f@nixpkgs.nixlore.dev>
References: <313409@nixpkgs.nixlore.dev> <313409.patch.c84934f2cf3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313409#discussion_r1667378196
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/neocmakelsp/default.nix b/pkgs/development/tools/language-servers/neocmakelsp/default.nix
> @@ -20,8 +20,8 @@ rustPlatform.buildRustPackage rec {
>      description = "A cmake lsp based on tower-lsp and treesitter";
>      homepage = "https://github.com/Decodetalkers/neocmakelsp";
>      license = licenses.mit;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ rewine ];
> +    platforms = platforms.linux ++ [ "x86_64-darwin" "aarch64-darwin" ];

```suggestion
    platforms = platforms.unix;
```

Unix includes both linux and darwin.
