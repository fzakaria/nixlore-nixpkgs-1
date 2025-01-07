From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 07 Jan 2025 15:14:19 +0000
Message-ID: <371541.rc1905605715@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.cc354c451cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1905605715
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1575,6 +1575,8 @@ self: super: with self; {
>  
>    beancount = callPackage ../development/python-modules/beancount { };
>  
> +  beancount3 = callPackage ../development/python-modules/beancount3 { };

We can move `beancount3/default.nix` to `beancount/3.nix` to make future refactors easier. Also note that there is a line of `beancount` in `pkgs/top-level/all-packages.nix` so we also need to add `beancount3` there.
