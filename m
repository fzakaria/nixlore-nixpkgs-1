From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Sun, 20 Oct 2024 04:03:41 +0000
Message-ID: <349725.rc1807611694@nixpkgs.nixlore.dev>
In-Reply-To: <349725.rc1807244975@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev> <349725.rc1807244975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#discussion_r1807611694
X-GitHub-Login: jcaesar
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

> I just mentioned this point given the amount of changes you've been making in here.

I merely applied nixfmt. I suppose I shouldn't have done that, it's unrelated to the content of the PR after all. (Thought I couldn't get a green CI without that, but I guess I can.)

> Github doesn't let me make a fine grained selection of what are the mandatory changes vs the optional changes (yet?)

Would adding a hint to that in the text work? (The GitHub UI is somewhat confusing with these things anyway…)

> which inherit a very ugly implementation in Nix. 

Ah, that's a point I hadn't heard yet, and now I also understand why you linked the nix source.
