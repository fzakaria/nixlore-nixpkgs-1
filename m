From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiper: init at 0.2.1
Date: Mon, 20 May 2024 04:05:36 +0000
Message-ID: <312615.rc1606218884@nixpkgs.nixlore.dev>
In-Reply-To: <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
References: <312615@nixpkgs.nixlore.dev> <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312615#discussion_r1606218884
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiper/package.nix b/pkgs/by-name/wi/wiper/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-fK+cy/a538ueBbn3AMC65JUwM/A2uWycvUmkFMHOGxs=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  postPatch = ''
> +    ln -sf ${./Cargo.lock} Cargo.lock
> +  '';

```suggestion
  cargoPatches = [
    (fetchpatch {
      url = "https://github.com/ikebastuz/wiper/commit/d6e2ab7385c4812c703bb2f7ecbad9203daeef7c.patch";
      hash = "sha256-lnsyMXwjAjoZEL1vOS1UkMkJAMMlVdMX9XPHzKZrHJU=";
    })
  ];

  cargoHash = "sha256-U0LngKSTRY+jtMy54kFiCFs2U1JKK+jas5uVzARU8SQ=";
```
