From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: don't install examples due to broken symlinks
Date: Fri, 07 Feb 2025 22:50:38 +0000
Message-ID: <379889.rc1947291403@nixpkgs.nixlore.dev>
In-Reply-To: <379889.patch.3500c9f71454@nixpkgs.nixlore.dev>
References: <379889@nixpkgs.nixlore.dev> <379889.patch.3500c9f71454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379889#discussion_r1947291403
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
> @@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
>      ./dont-call-setgroups-unconditionally.patch
>    ];
>  
> +  postPatch = ''
> +    # contains brocken symlinks
> +    rm examples/etc/*.pem

```suggestion
    rm -r examples
```
