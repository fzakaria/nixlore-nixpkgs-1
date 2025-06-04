From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Wed, 04 Jun 2025 15:50:28 +0000
Message-ID: <303209.rc2126934723@nixpkgs.nixlore.dev>
In-Reply-To: <303209.rc1825939746@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.rc1825939746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2126934723
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +  checkTarget = "test";
> +  doCheck = true;
> +
> +  # Remove tests that require networking
> +  postPatch = ''
> +    endpointTests="db clone fetch rebase pack optimize"
> +    for test in $endpointTests; do

I'm sure there was method in my madness at one point when I was playing around, but this is obviously simpler. Upstream got rid of these tests in the latest version anyway.
