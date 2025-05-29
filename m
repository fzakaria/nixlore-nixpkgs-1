From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Emscripten: node_modules fix, cache location fix.
Date: Thu, 29 May 2025 19:39:07 +0000
Message-ID: <411979.rc2114629487@nixpkgs.nixlore.dev>
In-Reply-To: <411979.r2879414881@nixpkgs.nixlore.dev>
References: <411979@nixpkgs.nixlore.dev> <411979.r2879414881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411979#discussion_r2114629487
X-GitHub-Login: willcohen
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

Per @Technius need to diagnose if these two lines can be removed with the patches from #411251 now merged.
