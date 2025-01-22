From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 14:04:02 +0000
Message-ID: <371082.rc1925378417@nixpkgs.nixlore.dev>
In-Reply-To: <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1925378417
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -1,43 +1,78 @@
> [...]
> +        .strip()
> +    )
> +    fileSize = os.path.getsize(xzFile)
> +
> +    finalXzFile = "nar/" + fileHash + ".nar.xz"
> +    os.rename(xzFile, finalXzFile)
> +
> +    with open(narInfoHash + ".narinfo", "w") as f:

Text-mode is the default, but this shows the code means to do so.

```suggestion
    with open(f"{narInfoHash}.narinfo", "wt") as f:
```
