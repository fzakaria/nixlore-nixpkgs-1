From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-vendor: allow retries for 10 times
Date: Tue, 19 Nov 2024 13:17:27 +0000
Message-ID: <357258.rc1848343715@nixpkgs.nixlore.dev>
In-Reply-To: <357258.patch.c73be49b2b9b@nixpkgs.nixlore.dev>
References: <357258@nixpkgs.nixlore.dev> <357258.patch.c73be49b2b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357258#discussion_r1848343715
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -20,9 +20,18 @@ def load_toml(path: Path) -> dict[str, Any]:
>          return tomllib.load(f)
>  
>  
> +def get_response(url):
> +    for _ in range(10):  # Retry if the request fails
> +        try:
> +            response = requests.get(url, stream=True)

Please add some timeout i.e. exponential backoff as well so we are not overloading crates.io with requests in case they are overloaded.
