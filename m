From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark: 9.1.4 -> 9.12.0
Date: Sat, 29 Jun 2024 15:17:43 +0000
Message-ID: <317052.rc1659865578@nixpkgs.nixlore.dev>
In-Reply-To: <317052.patch.7ed7025007b5@nixpkgs.nixlore.dev>
References: <317052@nixpkgs.nixlore.dev> <317052.patch.7ed7025007b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317052#discussion_r1659865578
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mark/default.nix b/pkgs/tools/text/mark/default.nix
> @@ -2,19 +2,29 @@
> [...]
> +    let
> +      skippedTests = [
> +        # Expects to be able to launch google-chrome
> +        "TestExtractMermaidImage"
> +      ];
> +    in [
> +      "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
> +    ];

decided to implement it like this to simplify adding additional tests in the future. i don't personally think this is redundant, but would be happy to remove it if we'd rather keep the list item as a simple string for now, because there's only one test that's being skipped.
