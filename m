From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: support `"10.rebuild-${kernel}: 1"` labels
Date: Sun, 19 Jan 2025 11:09:58 +0000
Message-ID: <374922.rc1921528513@nixpkgs.nixlore.dev>
In-Reply-To: <374922.patch.a226f13211ff@nixpkgs.nixlore.dev>
References: <374922@nixpkgs.nixlore.dev> <374922.patch.a226f13211ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374922#discussion_r1921528513
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -182,36 +182,45 @@ rec {
> [...]
> -          "5001+";
> -
> -    in
> -    "10.rebuild-${kernel}: ${number}"
> -  );
> +  getLabels =
> +    rebuildCountByKernel:
> +    lib.flatten (

```suggestion
    lib.concatLists (
```
This one is not recursive which is enough for this case.
