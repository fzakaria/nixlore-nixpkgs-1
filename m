From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zulu: add version check in passthru.tests
Date: Wed, 02 Jul 2025 18:59:58 +0000
Message-ID: <421637.rc2180781633@nixpkgs.nixlore.dev>
In-Reply-To: <421637.rc2180551519@nixpkgs.nixlore.dev>
References: <421637@nixpkgs.nixlore.dev> <421637.rc2180551519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421637#discussion_r2180781633
X-GitHub-Login: dtomvan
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

> Maybe `testVersion` could be extended to also take an optional list of additional keywords (or patterns) that must be found?

I think as far as the scope of this PR is concerned that would be a bit overkill. I don't think we need to look for arbitrary keywords in the output of `-version` here, because it's not that thorough of a functionality test anyways.
