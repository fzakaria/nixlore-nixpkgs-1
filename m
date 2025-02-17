From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Mon, 17 Feb 2025 02:39:36 +0000
Message-ID: <369375.rc1957511172@nixpkgs.nixlore.dev>
In-Reply-To: <369375.patch.498c2d6827dd@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.patch.498c2d6827dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1957511172
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -1,65 +1,82 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-BX3kc629FOh5cnD6Sa/69wKdhmhT3Rpz5ZvhnD4MclQ=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-veaqAbSJvoUzkn1OLYY3t3y9Bh8dzuenpLGO2yz/yaM=";
>    };
>  
>    patches = [
> +    # these 3 patches fix nixosTests.rasdaemon for v0.8.2

The only reason these patches are reverted is to fix `nixosTests.rasdaemon`?

If the test is broken and isn't currently fixable I'd expect the test to be marked as broken instead of reverting upstream commits? Keeping these reverted may prove to be impractical with new upstream releases anyway?
