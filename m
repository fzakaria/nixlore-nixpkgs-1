From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 23:00:51 +0000
Message-ID: <298665.rc1615349532@nixpkgs.nixlore.dev>
In-Reply-To: <298665.rc1615340071@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.rc1615340071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615349532
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lychee/tests/fail.nix b/pkgs/tools/networking/lychee/tests/fail.nix
> @@ -0,0 +1,21 @@
> [...]
> +    remap = { "https://exampl[e]\\.com" = site; };
> +  };
> +
> +  failure = testers.testBuildFailure linkCheck;
> +
> +in
> +  runCommand "link-check-fail" { inherit failure; } ''
> +    grep -F butwhere $failure/testBuildFailure.log >/dev/null

Changed it to `foos-missing-anchor`
`missing-anchor` would have been nicer but could accidentally match an error code or something.
