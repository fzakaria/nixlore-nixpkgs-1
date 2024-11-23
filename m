From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sat, 23 Nov 2024 11:39:37 +0000
Message-ID: <354823.rc1855177896@nixpkgs.nixlore.dev>
In-Reply-To: <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev> <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#discussion_r1855177896
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mock
> +  ];
> +
> +  disabledTests = [
> +    "test_from_feed_entry"

```suggestion
  disabledTests = [
    # Require network access
    "test_from_feed_entry"
```
Please leave a comment on why disable these tests.
