From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Thu, 17 Oct 2024 20:47:10 +0000
Message-ID: <349360.rc1805414876@nixpkgs.nixlore.dev>
In-Reply-To: <349360.r2376259821@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.r2376259821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1805414876
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py b/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py
> @@ -0,0 +1,223 @@
> [...]
> +    return {"url": url, "type": type_, "value": value, "git_sha_rev": git_sha_rev}
> +
> +
> +def download_file_with_checksum(url: str, destination_path: str, expected_checksum: str):
> +    """Downloads a file and computes its SHA-256 checksum while writing it to disk."""
> +    sha256_hash = hashlib.sha256()
> +    with requests.get(url, stream=True) as response:
> +        if response.status_code == 200:

```suggestion
        if response.ok:
```
