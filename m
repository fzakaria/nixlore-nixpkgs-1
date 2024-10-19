From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Sat, 19 Oct 2024 11:44:15 +0000
Message-ID: <349725.rc1807298759@nixpkgs.nixlore.dev>
In-Reply-To: <349725.rc1807244975@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev> <349725.rc1807244975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#discussion_r1807298759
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

@drupol I'd like to reach out indeed.

- The "Recent example of implementation" is empty
- Is the finalAttrs pattern even meaningful in this case? If I implement it here and somebody overrides `version`, they'll either see a hash mismatch, and have to override `src` (and the `version` contained therein), or they'll have the source in cache and will silently get the old version source.
- I generally dislike this sort of change suggestion / review comment given that
  - I'm not the maintainer
  - This is not an `init` PR / the problem was not introduced in this PR
  - The content of the PR is entirely unrelated to the suggested improvements
  - In effect, this feels like "I'm holding your PR hostage until you also do this other work for me"
- Given that this message was written 3 minutes after I opened the PR, I assume it is automated? It would be helpful to at least mark it as such.
