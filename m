From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: retry fetching tarballs
Date: Tue, 19 Nov 2024 14:49:19 +0000
Message-ID: <357262.rc1848505945@nixpkgs.nixlore.dev>
In-Reply-To: <357262.patch.63565778a296@nixpkgs.nixlore.dev>
References: <357262@nixpkgs.nixlore.dev> <357262.patch.63565778a296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357262#discussion_r1848505945
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -21,8 +22,17 @@ def load_toml(path: Path) -> dict[str, Any]:
> [...]
> +    )
> +    session = requests.Session()
> +    session.mount('http://', HTTPAdapter(max_retries=retries))
> +    session.mount('https://', HTTPAdapter(max_retries=retries))
> +
>      sha256_hash = hashlib.sha256()
> -    with requests.get(url, stream=True) as response:
> +    with session.get(url, stream=True) as response:

I liked the solution from the other PR, was pretty straightforward

But I guess this is more resilent
