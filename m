From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plemoljp, plemoljp-nf, plemoljp-hs: init at 1.7.1
Date: Sun, 24 Mar 2024 07:42:33 +0000
Message-ID: <298556.rc1536759478@nixpkgs.nixlore.dev>
In-Reply-To: <298556@nixpkgs.nixlore.dev>
References: <298556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298556#discussion_r1536759478
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31972,6 +31972,12 @@ with pkgs;
>  
>    please-cli = callPackage ../applications/misc/please-cli { };
>  
> +  plemoljp-font = callPackage ../data/fonts/plemoljp { };

```
- Attribute `pkgs.plemoljp-font` is a new top-level package using `pkgs.callPackage ./pkgs/data/fonts/plemoljp { /* ... */ }`.
  Please define it in pkgs/by-name/pl/plemoljp-font/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.
```

I didn't know we should prefer by-name style even if adding fonts. I'll update
