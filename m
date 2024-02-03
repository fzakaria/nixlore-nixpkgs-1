From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:56:44 +0000
Message-ID: <285089.rc1477113252@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.ed892915b8a7@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.ed892915b8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477113252
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/utils.rs b/pkgs/test/nixpkgs-check-by-name/src/utils.rs
> @@ -35,17 +35,61 @@ impl LineIndex {
>          // the vec
>          for split in s.split_inclusive('\n') {
>              index += split.len();
> -            newlines.push(index);
> +            newlines.push(index - 1);

Is this a bug fix? Based on the tests, I think it is. 💪🏻
