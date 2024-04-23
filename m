From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: 20231021.309 -> 20240423.38
Date: Tue, 23 Apr 2024 02:29:17 +0000
Message-ID: <305882.rc1575564112@nixpkgs.nixlore.dev>
In-Reply-To: <305882.rc1575351169@nixpkgs.nixlore.dev>
References: <305882@nixpkgs.nixlore.dev> <305882.rc1575351169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305882#discussion_r1575564112
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -88,7 +89,23 @@ melpaBuild {
> [...]
> +
> +    tmpdir="$(mktemp -d)"
> +    git clone --depth=1 https://github.com/manateelazycat/lsp-bridge.git "$tmpdir"
> +
> +    pushd "$tmpdir"
> +    commit=$(git show -s --pretty='format:%H')
> +    # Based on: https://github.com/melpa/melpa/blob/2d8716906a0c9e18d6c979d8450bf1d15dd785eb/package-build/package-build.el#L523-L533
> +    version=$(git show -s --pretty='format:%cd' --date='format:%Y%m%d.%H%M')

Good catch! I've updated the PR with your snippet, thanks!
