From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Wed, 19 Mar 2025 17:12:40 +0000
Message-ID: <391262.rc2003860581@nixpkgs.nixlore.dev>
In-Reply-To: <391262.rc2003743469@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.rc2003743469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2003860581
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

Did not work for me last time I checked.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#sources says:

> When fetching from GitHub, always reference revisions by their full commit hash. GitHub shares commit hashes among all forks and returns `404 Not Found` when a short commit hash is ambiguous. It already happened in Nixpkgs for short, 6-character commit hashes.

I think this is the same thing. Probably another fork had a conflicting tag, which is a ridiculous behavior, if so
