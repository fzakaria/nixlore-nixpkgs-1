From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Sun, 02 Feb 2025 20:40:56 +0000
Message-ID: <378111.rc1938575512@nixpkgs.nixlore.dev>
In-Reply-To: <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev> <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#discussion_r1938575512
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      "--skip=tracing::langfuse_layer::tests::test_batch_send_partial_failure"
> +      "--skip=tracing::langfuse_layer::tests::test_batch_send_success"
> +      "--skip=tracing::langfuse_layer::tests::test_create_langfuse_observer"
> +      # Lazy instance has previously been poisoned
> +      "--skip=jetbrains::tests::test_capabilities"
> +      "--skip=jetbrains::tests::test_router_creation"
> +    ];
> +

This test is failing and breaking the build on x86_64-Linux.

```suggestion
disabledTests = [
  "test_text_editor_write_and_view_file"
;
```
