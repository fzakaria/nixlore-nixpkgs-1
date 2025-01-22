From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 03:48:49 +0000
Message-ID: <371082.rc1924655448@nixpkgs.nixlore.dev>
In-Reply-To: <371082.rc1920181550@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.rc1920181550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1924655448
X-GitHub-Login: thomasjm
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

This proposal turns 3 lines into almost 30 for an advantage I don't really see. As you say, the script is very simple--it pretty much just hashes lots of files and writes the results. If there is an exception, I already know what the stack trace will be: `main -> processItem`. I think it's very easy to debug as-is and I would like to keep it simple.
