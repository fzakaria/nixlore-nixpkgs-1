From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Fri, 06 Dec 2024 06:08:43 +0000
Message-ID: <337548.rc1872654024@nixpkgs.nixlore.dev>
In-Reply-To: <337548@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#discussion_r1872654024
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asset-ripper/package.nix b/pkgs/by-name/as/asset-ripper/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +buildDotnetModule (finalAttrs: {
> +  pname = "AssetRipper";
> +  version = "1.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "AssetRipper";
> +    repo = "AssetRipper";
> +    rev = "refs/tags/${finalAttrs.version}";

Please rebase on master branch and do this:
```suggestion
    tag = finalAttrs.version;
```
See #355973.
