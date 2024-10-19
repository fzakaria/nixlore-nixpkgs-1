From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Sat, 19 Oct 2024 11:51:36 +0000
Message-ID: <349725.rc1807301223@nixpkgs.nixlore.dev>
In-Reply-To: <349725.rc1807244975@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev> <349725.rc1807244975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#discussion_r1807301223
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
> @@ -1,5 +1,17 @@
> [...]
> +  python3,
> +  openssl,
> +  which,
> +  curl,
> +  cmake,
> +  ninja,
> +}:
>  stdenv.mkDerivation rec {

Github doesn't let me make a fine grained selection of what are the mandatory changes vs the optional changes (yet?). So, no I'm not holding anything in hostage here, feel free to ignore my suggestion(s) if you want to. I just mentioned this point given the amount of changes you've been making in here. Using the `finalAttrs` pattern is mostly to remove the use of the `rec` keyword, which inherit a very ugly implementation in Nix. Thanks for notifying me about the "Recent example of implementation", I'll update my Github saved replies.
