From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 09:57:41 +0000
Message-ID: <349360.rc1807278486@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807278486
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,247 @@
> [...]
> +
> +        # ignore local dependenices
> +        if "source" not in pkg.keys():
> +            continue
> +
> +        source: str = pkg["source"]
> +
> +        if source.startswith("git+"):

I think it would add readability splitting `git+` & `registry+` processing to separate functions, and factor out the common part afterwards:

```py
    for pkg in cargo_toml["package"]:

        # ignore local dependenices
        if "source" not in pkg.keys():
            continue

        source: str = pkg["source"]
        if source.startswith("git+"): # maybe use str.partition if it always as a `+`
            result = [not_good_at_names]_git(...)
        elif source.startswith("registry+"):
            result = [not_good_at_names]_registry(...)
        else:
            raise ...;

        process_common_part(result)
```
