From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: remove most --replace usages
Date: Tue, 08 Jul 2025 14:14:47 +0000
Message-ID: <420365.rc2192653948@nixpkgs.nixlore.dev>
In-Reply-To: <420365.patch.00d0ced332d7@nixpkgs.nixlore.dev>
References: <420365@nixpkgs.nixlore.dev> <420365.patch.00d0ced332d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420365#discussion_r2192653948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
> @@ -36,8 +36,8 @@ buildPythonPackage rec {
>      do
>        # https://docs.python.org/3/whatsnew/3.12.html#id3
>        substituteInPlace pyu2f/tests/$path \
> -        --replace "assertEquals" "assertEqual" \
> -        --replace "assertRaisesRegexp" "assertRaisesRegex"
> +        --replace-quiet "assertEquals" "assertEqual" \

Since we have a list of files here, we might as well clean out the list and use replace-fail
