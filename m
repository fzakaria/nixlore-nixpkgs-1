From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 14:10:44 +0000
Message-ID: <371082.rc1925389420@nixpkgs.nixlore.dev>
In-Reply-To: <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1925389420
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -1,43 +1,78 @@
> [...]
> +    with open("nix-cache-info", "w") as f:
> +        f.write("StoreDir: " + nixPrefix + "\n")
>  
> -  fileHash = subprocess.run(["nix-hash", "--base32", "--type", "sha256", "--flat", xzFile], capture_output=True).stdout.decode().strip()
> -  fileSize = os.path.getsize(xzFile)
> +    with Pool(processes=numWorkers) as pool:
> +        worker = partial(processItem, nixPrefix=nixPrefix, outDir=outDir)
> +        pool.map(worker, closures)

If we did the strings-for-errors, it would look like this.

```suggestion
        results = pool.map(worker, closures)
        for result in results:
           if result is not None:
               print(result, file=sys.stderr, flush=True)
        return 0 if all(r is None for r in results) else 1
```
