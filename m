From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 03:33:51 +0000
Message-ID: <371082.rc1924645876@nixpkgs.nixlore.dev>
In-Reply-To: <371082.rc1920201836@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.rc1920201836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1924645876
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -39,5 +37,29 @@ def dropPrefix(path):
> [...]
> +    f.write("StoreDir: " + nixPrefix + "\n")
> +
> +  with Pool(processes=args.num_workers) as pool:
> +    worker = partial(processItem, nixPrefix=nixPrefix, outDir=outDir)
> +    pool.map(worker, closures)
> +
> +if __name__ == "__main__":
> +  main()

Hmm, I haven't seen this pattern before. I think this actually just makes it more confusing since `main` here doesn't return a value. Python will already exit with a nonzero exit code if there's an unhandled exception.
