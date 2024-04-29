From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Mon, 29 Apr 2024 13:55:26 +0000
Message-ID: <298641.rc1583137057@nixpkgs.nixlore.dev>
In-Reply-To: <298641.patch.a3beb09a7044@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev> <298641.patch.a3beb09a7044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#discussion_r1583137057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -52,23 +54,24 @@ stdenv.mkDerivation rec {
> [...]
> -    ./skip-CONFIGURE_COMMAND.patch
> +    # ./skip-CONFIGURE_COMMAND.patch
>  
>      # Allow building without non-free v2 dashboard.
>      (fetchpatch {
> -      url = "https://github.com/peat-psuwit/netdata/commit/6ccbdd1500db2b205923968688d5f1777430a326.patch";
> -      hash = "sha256-jAyk5HlxdjFn5IP6jOKP8/SXOraMQSA6r1krThe+s7g=";
> +      url = "https://github.com/netdata/netdata/pull/17240.patch";

```suggestion
      url = "https://github.com/netdata/netdata/pull/17240/commits/b108df72281633234b731b223d99ec99f1d36adf.patch";
```
since the PR is not merged, we cannot fetch it by the PR number
