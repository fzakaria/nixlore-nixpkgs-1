From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 13:59:34 +0000
Message-ID: <371082.rc1925371296@nixpkgs.nixlore.dev>
In-Reply-To: <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1925371296
X-GitHub-Login: philiptaron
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

Changing the local directory in a multiprocessing pool is really sketchy. Since you're passing in the same path each time, and the process has changed local directory before entering the pool, it's also not necessary.

```suggestion
```
