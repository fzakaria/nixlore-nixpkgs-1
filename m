From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Thu, 23 Jan 2025 02:09:08 +0000
Message-ID: <371082.rc1926260296@nixpkgs.nixlore.dev>
In-Reply-To: <371082.rc1925371296@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.rc1925371296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1926260296
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -1,43 +1,78 @@
> [...]
>  
> -os.chdir(os.environ["out"])
> +def dropPrefix(path, nixPrefix):
> +    return path[len(nixPrefix + "/") :]
> +
> +
> +def processItem(item, nixPrefix, outDir):
> +    os.chdir(outDir)

> Since you're passing in the same path each time, and the process has changed local directory before entering the pool, it's also not necessary.

I think that may not be true on macOS, which uses separate processes for its threadpools. I'd have to test to be sure.

But, what we can do is just not depend on the pwd. Let me update this to explicitly join the `outDir` onto all paths we deal with.
