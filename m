From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Tue, 19 Nov 2024 10:54:02 +0000
Message-ID: <356862.rc1848114745@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#discussion_r1848114745
X-GitHub-Login: TomaSajt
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

`for _ in range(10):` might be easier
