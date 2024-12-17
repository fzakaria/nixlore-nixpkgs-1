From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 01:01:02 +0000
Message-ID: <365681.rc1887761470@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.8caab63f6ab8@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.8caab63f6ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887761470
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "markitdown"
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    # Require network access
> +    "test_markitdown_remote"

It also checks for the `GITHUB_ACTIONS` environment variable to skip [1]. This is also good tho.

[1] https://github.com/microsoft/markitdown/blob/19c111251b779bbe10ff319e59a7899545cd4b64/tests/test_markitdown.py#L11
