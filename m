From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.46 -> 1.2.48
Date: Tue, 03 Dec 2024 21:24:04 +0000
Message-ID: <359440.rc1868385549@nixpkgs.nixlore.dev>
In-Reply-To: <359440.patch.db6cb512e542@nixpkgs.nixlore.dev>
References: <359440@nixpkgs.nixlore.dev> <359440.patch.db6cb512e542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359440#discussion_r1868385549
X-GitHub-Login: getchoo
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

```suggestion
      ]
      ++ lib.optional stdenv.hostPlatform.isDarwin "TestCache";
```
Seems there are some [permission issues](https://logs.ofborg.org/?key=nixos/nixpkgs.359440&attempt_id=62589cca-19f6-4366-86c4-3f93476a1e46) with temporary files on Darwin. Pretty sure this is fine
