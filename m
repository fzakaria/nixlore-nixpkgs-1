From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Fri, 17 Jan 2025 13:18:52 +0000
Message-ID: <371082.rc1920181550@nixpkgs.nixlore.dev>
In-Reply-To: <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1920181550
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -39,5 +37,29 @@ def dropPrefix(path):
> [...]
> +  os.makedirs("nar", exist_ok=True)
> +
> +  with open("nix-cache-info", "w") as f:
> +    f.write("StoreDir: " + nixPrefix + "\n")
> +
> +  with Pool(processes=args.num_workers) as pool:
> +    worker = partial(processItem, nixPrefix=nixPrefix, outDir=outDir)
> +    pool.map(worker, closures)

I pretty strongly favor a locally defined function over `functools.partial`, since that maintains typing information. We also need to maintain some amount of exception handling information.

Here's a sketch of what I'm thinking of, taking some care to maintain the Python stack trace (which actually might not be needed in this case, since process_item is so simple.)

```suggestion

  @dataclass(frozen=True)
  class ProcessError:
     exception: Exception
     traceback: str
     
     def __str__(self):
        return f"{self.e.__class__.__name__}: {self.e}\n{self.traceback}"
     
  def perform_work_in_process(item):
     try:
        processItem(item, nixPrefix=nixPrefix, outDir=outDir)
        return None
     except Exception as e:
        return ProcessError(e, traceback.format_exc())

  with Pool(processes=args.num_workers) as pool:
    async_results = [pool.apply_async(lambda: perform_work_in_process(item=item) for item in closures]
    results = [r.get() for r in results]
    errors = [e for e in results if e is not None]
    pool.join()
    if len(errors) > 0:
       print("Encountered these errors:")
       for error in errors:
          print(str(error))
          
       return 1
    else:
      return 0
```
