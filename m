From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Fri, 27 Jun 2025 22:02:12 +0000
Message-ID: <419421.rc2172921699@nixpkgs.nixlore.dev>
In-Reply-To: <419421.rc2165071587@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev> <419421.rc2165071587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#discussion_r2172921699
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
> +    description = "A portable version of LEGO Island (Version 1.1, English) based on the isle decompilation project.";
> +    homepage = "https://github.com/isledecomp/isle-portable";
> +    license = lib.licenses.unfree;

I think they mean that their code is under those terms, like nixpkgs is licensed under MIT, while packages outputted by it may not be MIT. If what your saying is true, they wouldn't even be allowed to distribute this code, as it's copyrighted and they have basically reverse-engineered something that closely resembles the original codebase made by LEGO?

So my suggestion would be:
```
license = with lib.licenses; [
  lgpl3Plus
  mit
  unfree
];
```

But I don't know how much more useful that is than just `lib.licenses.unfree`, but it would be more correct nontheless...
