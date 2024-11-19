From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Tue, 19 Nov 2024 11:08:03 +0000
Message-ID: <356862.rc1848146858@nixpkgs.nixlore.dev>
In-Reply-To: <356862.rc1848114745@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev> <356862.rc1848114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#discussion_r1848146858
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -20,9 +20,19 @@ def load_toml(path: Path) -> dict[str, Any]:
>          return tomllib.load(f)
> 
> +def gethtml(url):
> +    i = 0
> +    while i < 10:

Something like this, you say?

```python
    for _ in range(10): # Retry if the request fails
        try:
            response = requests.get(url, stream=True)
            return response
        except requests.exceptions.RequestException:
            pass
```
