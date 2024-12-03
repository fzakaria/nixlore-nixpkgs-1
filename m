From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.46 -> 1.2.48
Date: Tue, 03 Dec 2024 21:29:21 +0000
Message-ID: <359440.rc1868391123@nixpkgs.nixlore.dev>
In-Reply-To: <359440.rc1868385549@nixpkgs.nixlore.dev>
References: <359440@nixpkgs.nixlore.dev> <359440.rc1868385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359440#discussion_r1868391123
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -2,31 +2,32 @@
> [...]
> +
> +  # skip tests that require network access
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        "TestCluster"
> +        "TestRhRegionCommand"
> +      ];

Strangely enough, this test did not fail on aarch64-darwin (with sandbox). I'll add this one too. Again thank you for your help with this one!
