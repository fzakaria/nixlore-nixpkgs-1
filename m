From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:13:11 +0000
Message-ID: <349360.rc1807380945@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807380945
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +    method = sys.argv[1]
> +
> +    if method == "create-vendor-staging":
> +        create_vendor_staging(lockfile_path=sys.argv[2], out_dir=sys.argv[3])
> +    elif method == "create-vendor":
> +        create_vendor(vendor_staging_dir=sys.argv[2], out_dir=sys.argv[3])
> +    else:
> +        raise Exception(f"Unknown method: {method}")

I would make create your own `Exception` at the start of the script:

```
class Error(Exception):
    pass
```

and than catch this exception in the main method:

```
try:
    ...
exception Error as e:
   eprint(e)
```

This won't show than error stacktraces for our own errors, which is a bit more user friendly (because users often don't find the relevant error from a stack trace).
