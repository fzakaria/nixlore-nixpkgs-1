From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Wed, 02 Apr 2025 15:27:32 +0000
Message-ID: <391520.rc2025082829@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2025082829
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -14,13 +15,31 @@
> [...]
> +
> +    with tempfile.TemporaryDirectory() as tmpdirname:
> +        # Copy grammar to a temporary directory
> +        run_cmd(["cp", "--no-preserve=mode,ownership", "-r", f"{path}/.", tmpdirname])
> +
> +        # Run the tree-sitter test command
> +        test_result = sub.run(
> +            [bins["tree-sitter"], "test"],

Shouldn't we do such checks in `checkPhase`?
