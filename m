From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zulu: add version check in passthru.tests
Date: Thu, 03 Jul 2025 00:11:52 +0000
Message-ID: <421637.rc2181200355@nixpkgs.nixlore.dev>
In-Reply-To: <421637.rc2180551519@nixpkgs.nixlore.dev>
References: <421637@nixpkgs.nixlore.dev> <421637.rc2180551519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421637#discussion_r2181200355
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

@dtomvan I merged your commit, but it was failing checks, so I added another commit that seems to be working. Apparently the issue with `zulu23` wasn't limited to `zulu23` but can happen on any "nn.0.0" version because the ".0.0" part is not displayed in the version output.

It took me a couple of tries to get this right, but I think the current force-push should pass the tests.

See the comments in 93cc932ee66da799dabd036a5e957443ed6a8172 for details.

I can squash the PR if everything looks good.
