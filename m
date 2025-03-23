From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sun, 23 Mar 2025 13:29:23 +0000
Message-ID: <391262.rc2009117489@nixpkgs.nixlore.dev>
In-Reply-To: <391262.rc2003743469@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.rc2003743469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2009117489
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
> @@ -22,7 +22,8 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "lmfit";
>      repo = "uncertainties";
> -    tag = version;
> +    # tag = version; # will fail
> +    rev = "1238d37c6ed87d018e696589716de488e7d9eca7";

Re-checked this myself, and you are correct. So, done.

> README

It is about short revisions, but tag are also, essentially, short revisions, since GitHub did return 404 for me for this, I think it applies.
