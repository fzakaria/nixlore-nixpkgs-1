From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Thu, 17 Oct 2024 20:51:13 +0000
Message-ID: <349360.rc1805418929@nixpkgs.nixlore.dev>
In-Reply-To: <349360.r2376259821@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.r2376259821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1805418929
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py b/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py
> @@ -0,0 +1,223 @@
> [...]
> +        if response.status_code == 200:
> +            with open(destination_path, 'wb') as file:
> +                for chunk in response.iter_content(1024):  # Download in chunks
> +                    if chunk:  # Filter out keep-alive chunks
> +                        file.write(chunk)
> +                        sha256_hash.update(chunk)  # Update checksum while writing to file
> +        else:
> +            raise Exception(f"Failed to download file from {url}. Status code: {response.status_code}")

I would invert the condition to avoid too much nesting:

```py
def download_file_with_checksum(url: str, destination_path: str, expected_checksum: str):
    with .. as:
        if ...:
            with .. as:
                for ..:
                    if ...:
                        ...
        else:
            raise
```
to
```py
def download_file_with_checksum(url: str, destination_path: str, expected_checksum: str):
    with .. as:
        if not ...:
            raise
        
        with .. as:
            for ..:
                if ...:
                    ...
```
