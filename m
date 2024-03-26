From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Tue, 26 Mar 2024 16:08:45 +0000
Message-ID: <299088.rc1539569506@nixpkgs.nixlore.dev>
In-Reply-To: <299088.patch.49250ca93047@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev> <299088.patch.49250ca93047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#discussion_r1539569506
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh b/pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh
> @@ -0,0 +1,47 @@
> +# A setup-hook for Darwin that acts like auto patchelf: for any executable in
> +# $out/bin, for any dynamic libraries it depends on which don’t have a full
> +# path, this hook looks for those libraries in all this package’s dependencies
> +# (and in this package’s own lib folder).
> +
> +# First, for every dependency that has a /lib/ dir, put it in a search path.
> +fixDarwinDylibReferencesHook() {
> +    addToSearchPath FIX_DYNLIB_PATH "$1/lib"

I kind of free-styled this envvar name, but obviously this pollutes the entire build script with a pretty obscure name. Should we call it `NIX_...`? Any better names?

And going meta: what I'm really doing here is just accumulating a list of directories that might contain dynlibs. Surely that already exists somehow? Maybe an existing hook we can reuse? I can't imagine this is the first time anyone needs this.
