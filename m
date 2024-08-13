From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.beniget: 0.4.1 -> 0.4.2.post1
Date: Tue, 13 Aug 2024 14:48:47 +0000
Message-ID: <333208.rc1715433756@nixpkgs.nixlore.dev>
In-Reply-To: <333208.patch.20ba6d165ed5@nixpkgs.nixlore.dev>
References: <333208@nixpkgs.nixlore.dev> <333208.patch.20ba6d165ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333208#discussion_r1715433756
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
> @@ -5,22 +5,25 @@
> [...]
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "serge-sans-paille";
> -    repo = pname;
> +    repo = "gast";
>      rev = version;

If you are already performing semantic changes, I'd also use `rev = "refs/tags/${version}"` here, as that makes sure the same revision will be downloaded in case upstream all of a sudden decides to push a branch with the same name of one of the tags. Also, I'd perform this change in a separate PR.
