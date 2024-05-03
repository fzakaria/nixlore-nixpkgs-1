From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Fri, 03 May 2024 14:04:01 +0000
Message-ID: <306125.rc1589253271@nixpkgs.nixlore.dev>
In-Reply-To: <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1589253271
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      skippedTests = [
> +        "TestGithooksCompliesWithGit" # Needs internet to download all hooks documentation.
> +        "TestUpdateImages" # Needs docker/podman.
> +        ];
> +    in
> +    ''
> +      # Disable some tests.
> +      checkFlags="-v -skip (${builtins.concatStringsSep "|" skippedTests})"

Not needed in preCheck, you can write it directly as a derivation attribute
