From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Tue, 06 May 2025 22:32:33 +0000
Message-ID: <395892.rc2076437052@nixpkgs.nixlore.dev>
In-Reply-To: <395892.rc2076420383@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.rc2076420383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2076437052
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    changelog = "https://github.com/JohnnyMorganz/luau-lsp/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      anninzy
> +      HeitorAugustoLN
> +    ];
> +    mainProgram = "luau-lsp";
> +    platforms = lib.platforms.all;

Use:
```nix
badPlatforms = [
  # Could not find a package configuration file provided by "Protobuf"
  # It is unclear why this is only happening on x86_64-darwin
  "x86_64-darwin"
];
