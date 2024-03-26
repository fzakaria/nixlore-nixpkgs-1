From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Tue, 26 Mar 2024 16:09:29 +0000
Message-ID: <299088.rc1539570589@nixpkgs.nixlore.dev>
In-Reply-To: <299088.patch.49250ca93047@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev> <299088.patch.49250ca93047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#discussion_r1539570589
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh b/pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh
> @@ -0,0 +1,47 @@
> [...]
> +# path, this hook looks for those libraries in all this package’s dependencies
> +# (and in this package’s own lib folder).
> +
> +# First, for every dependency that has a /lib/ dir, put it in a search path.
> +fixDarwinDylibReferencesHook() {
> +    addToSearchPath FIX_DYNLIB_PATH "$1/lib"
> +}
> +addEnvHooks "$targetOffset" fixDarwinDylibReferencesHook

I have no idea how cross compiling works 😂🫣
