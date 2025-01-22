From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 13:57:09 +0000
Message-ID: <371082.rc1925367463@nixpkgs.nixlore.dev>
In-Reply-To: <371082.rc1920181550@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.rc1920181550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1925367463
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

Yeah, I hear that. Let me resolve this and make a more simple suggestion.
