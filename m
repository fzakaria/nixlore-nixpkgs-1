From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sun, 20 Oct 2024 13:46:06 +0000
Message-ID: <349360.rc1807827556@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807827556
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -0,0 +1,278 @@
> [...]
> +
> +def parse_git_source(source: str) -> GitSourceInfo:
> +    match = GIT_SOURCE_REGEX.match(source)
> +    if match is None:
> +        raise Exception(f"Unable to process git source: {source}.")
> +    # hack: make the type system accept that the function outputs GitSourceInfo
> +    source_info: Any = match.groupdict(default=None)
> +    return source_info

`typing.cast` allow you to explicitely perform the same hack, in a cleaner way
```suggestion
    return cast(GitSourceInfo, match.groupdict(default=None))
```
