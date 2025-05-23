From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Fri, 23 May 2025 15:20:29 +0000
Message-ID: <409244.rc2104819501@nixpkgs.nixlore.dev>
In-Reply-To: <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2104819501
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  meta = {
> +    description = "PyMuPDF Utilities for LLM/RAG - converts PDF pages to Markdown format for Retrieval-Augmented Generation";
> +    homepage = "https://github.com/pymupdf/RAG";
> +    changelog = "https://github.com/pymupdf/RAG/blob/${src.tag}/CHANGES.md";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ ryota2357 ];
> +    platforms = lib.platforms.unix;

```suggestion
```
The `buildPythonPackage`builder sets meta.platforms by default, so this line can be removed unless this package is intended for a specific platform.

https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines
> meta.platforms takes the default value in many cases. It does not need to be set explicitly unless the package requires a specific platform.
