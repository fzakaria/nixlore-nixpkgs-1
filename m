From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: improve parallel fetching and add timeout
Date: Tue, 22 Apr 2025 15:02:53 +0000
Message-ID: <400865.rc2054315646@nixpkgs.nixlore.dev>
In-Reply-To: <400865.patch.2e9823f040a6@nixpkgs.nixlore.dev>
References: <400865@nixpkgs.nixlore.dev> <400865.patch.2e9823f040a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400865#discussion_r2054315646
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -17,6 +18,13 @@
>  
>  eprint = functools.partial(print, file=sys.stderr)
>  
> +# these constants control how the tarballs are downloaded using the requests library
> +MAX_WORKERS = min(5, os.cpu_count() or 1)
> +CONNECT_TIMEOUT = 2
> +READ_TIMEOUT = 10

```suggestion
CONNECT_TIMEOUT = 2
# max. seconds between packets
READ_TIMEOUT = 10
```
Should make it obvious that this is not a timeout on the entire request.

If this timeout only applies to crates.io / other registries a connect timeout of 2 seconds might be okay. The git fetcher would need more.
