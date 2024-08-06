From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 06 Aug 2024 20:04:50 +0000
Message-ID: <301350.rc1706053543@nixpkgs.nixlore.dev>
In-Reply-To: <301350.r2222144584@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.r2222144584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706053543
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/replace-in-path/default.nix b/pkgs/test/replace-in-path/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +        grep -F "@It'sOdd2Me@" $failed/testBuildFailure.log
> +        grep -F 'more precise `substitute` function' $failed/testBuildFailure.log
> +
> +        # Shouldn't see irrelevant details.
> +        grep -q -v -e "Header|before|middle|after|Trailer" $failed/testBuildFailure.log
> +
> +        # Shouldn't see the "cannot detect" version.
> +        grep -q -v -F "cannot detect due to space" $failed/testBuildFailure.log

Probably another unintentional `-v`.
