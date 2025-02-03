From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Mon, 03 Feb 2025 02:40:46 +0000
Message-ID: <378111.rc1938690516@nixpkgs.nixlore.dev>
In-Reply-To: <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev> <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#discussion_r1938690516
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      "--skip=config::base::tests::test_secret_management"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # Lazy instance has previously been poisoned
> +      "--skip=jetbrains::tests::test_capabilities"
> +      "--skip=jetbrains::tests::test_router_creation"
> +    ];
> +

```suggestion
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
    # "should have a current working dir: Os" when sandbox enabled
    "test_text_editor_undo_edit"
    "test_text_editor_write_and_view_file"
  ];
```
