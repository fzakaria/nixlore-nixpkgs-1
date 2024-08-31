From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Sat, 31 Aug 2024 13:52:38 +0000
Message-ID: <338217.rc1739719539@nixpkgs.nixlore.dev>
In-Reply-To: <338217.patch.2606ae99a748@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev> <338217.patch.2606ae99a748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1739719539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -79,7 +79,7 @@ python.pkgs.buildPythonApplication rec {
>    dependencies = with python.pkgs; [
>      aeidon
>      ahocorasick-rs
> -    borgbackup
> +    ((toPythonModule borgbackup).override { python3 = python; })

```suggestion
    (toPythonModule (borgbackup.override { python3 = python; }))
```
