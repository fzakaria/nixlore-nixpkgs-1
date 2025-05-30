From: "glebdovzhenko" <glebdovzhenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Emscripten: node_modules fix, cache location fix.
Date: Fri, 30 May 2025 05:38:31 +0000
Message-ID: <411979.rc2115175510@nixpkgs.nixlore.dev>
In-Reply-To: <411979.rc2114629487@nixpkgs.nixlore.dev>
References: <411979@nixpkgs.nixlore.dev> <411979.rc2114629487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411979#discussion_r2115175510
X-GitHub-Login: glebdovzhenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/locate_cache.sh b/pkgs/development/compilers/emscripten/locate_cache.sh
> @@ -0,0 +1,6 @@
> +if [ -z "${EM_CACHE}" ]
> +then
> +  export EM_CACHE="/tmp/$(basename $(realpath $(dirname $(which emcc))/..))_cache"
> +  cp -r $(dirname $(which emcc))/../share/emscripten/cache $EM_CACHE
> +  chmod +rwX -R $EM_CACHE

So I tested if `cp && chmod` are needed with #411251 merged and I found that they're not. So I've updated the PR. Hope that's ok.
