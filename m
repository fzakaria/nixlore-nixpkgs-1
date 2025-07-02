From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zulu: add version check in passthru.tests
Date: Wed, 02 Jul 2025 21:39:17 +0000
Message-ID: <421637.rc2181022636@nixpkgs.nixlore.dev>
In-Reply-To: <421637.rc2180551519@nixpkgs.nixlore.dev>
References: <421637@nixpkgs.nixlore.dev> <421637.rc2180551519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421637#discussion_r2181022636
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -141,6 +141,18 @@ let
> [...]
> +      # Our Zulu 23 package is a special case (and should be deleted as it is End-of-Life)
> +      expected_version=$(if [[ "${dist.jdkVersion}" == 23* ]]; then echo 23; else echo "${dist.jdkVersion}"; fi)
> +      echo "Output is: $output"
> +      echo "$output" | grep -q "$expected_version"
> +      echo "$output" | grep -q "OpenJDK"
> +      echo "$output" | grep -q "Zulu"
> +    '';
> +

> it's not that thorough of a functionality test anyways.

Fair enough. We don't _need_ it. I thought it was nice to check that it is actually the distribution of OpenJDK it claims to be. But definitely not necessary.
