From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Sat, 04 Jan 2025 05:31:17 +0000
Message-ID: <370753.rc1902347435@nixpkgs.nixlore.dev>
In-Reply-To: <370753.rc1902253597@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev> <370753.rc1902253597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1902347435
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
> @@ -69,6 +70,13 @@ stdenv.mkDerivation {
>      oniguruma
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/haiwen/seafile-server/pull/658.patch";

> I thought the PR merged is very unlikely to change

It is, but it's still possible and there's no reason to depend on it when we don't have to

> Also we should avoid vendoring patches as this just leads to size increase of nixpkgs tarball.

But yeah this isn't fun. I suggest grabbing the patch for the current HEAD SHA over completely vendoring it -- and leaving a comment for anyone looking this over in the future

```nix
# https://github.com/haiwen/seafile-server/pull/658
# Favored over backporting the eventually merged commit as it doesn't contain behavioral changes
fetchpatch {
  url = "https://github.com/haiwen/seafile-server/commit/8029a11a731bfe142af43f230f47b93811ebaaaa.patch";
  hash = "sha256-HEbuvPDOvRQfgj4kHGe004DdXdi5gCTcuOTsUG+Trcs=";
};
```
