From: "raphiz" <raphiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: auto-detect native version and patch file-events
Date: Thu, 30 May 2024 05:58:21 +0000
Message-ID: <277721.rc1619982249@nixpkgs.nixlore.dev>
In-Reply-To: <277721.patch.11692ab62c05@nixpkgs.nixlore.dev>
References: <277721@nixpkgs.nixlore.dev> <277721.patch.11692ab62c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277721#discussion_r1619982249
X-GitHub-Login: raphiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/patching.sh b/pkgs/development/tools/build-managers/gradle/patching.sh
> @@ -0,0 +1,29 @@
> +extractVersion() {
> +    local jar version
> +    local prefix="$1"
> +    shift
> +    local candidates="$@"
> +
> +    jar="$(basename $(ls -1 "$@" | grep -Ev '.-(linux|osx|freebsd|windows)-'))"

I think we can simply rely on `sort` for this, no?
```suggestion
    jar="$(basename -a $candidates | sort | head -n1)"
```
