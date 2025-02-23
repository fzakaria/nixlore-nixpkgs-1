From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for non-emulatable platforms
Date: Sun, 23 Feb 2025 09:49:50 +0000
Message-ID: <384413.rc1966726423@nixpkgs.nixlore.dev>
In-Reply-To: <384413.rc1966725871@nixpkgs.nixlore.dev>
References: <384413@nixpkgs.nixlore.dev> <384413.rc1966725871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384413#discussion_r1966726423
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -10,8 +10,24 @@ buildNodejs {
> [...]
> +    # This patch is concerning.
> +    # https://github.com/nodejs/node/issues/54576
> +    # It is only supposed to affect clang >= 17, but I'm seeing it on clang 19.
> +    # I'm keeping the predicate for this patch pretty strict out of caution,
> +    # so if you see the error it's supposed to prevent, feel free to loosen it.
> +    (fetchpatch2 {
> +      url = "https://raw.githubusercontent.com/rubyjs/libv8-node/62476a398d4c9c1a670240a3b070d69544be3761/patch/v8-no-assert-trivially-copyable.patch";
> +      hash = "sha256-hSTLljmVzYmc3WAVeRq9EPYluXGXFeWVXkykufGQPVw=";

I think it makes more sense for us to use another distro's patches if we're not super clear on the patch's long term situation because we can refer back to the other distro in order to see how they adjust the patch moving forward. If you think this is a silly/counterproductive/antisocial/etc argument I will gladly vendor it though!
