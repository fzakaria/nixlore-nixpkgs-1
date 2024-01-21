From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Sun, 21 Jan 2024 04:44:30 +0000
Message-ID: <281858.rc1460717060@nixpkgs.nixlore.dev>
In-Reply-To: <281858.r1834924668@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.r1834924668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1460717060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/40.nix b/pkgs/development/python-modules/cryptography/40.nix
> @@ -0,0 +1,112 @@
> [...]
> +      Our goal is for it to be your "cryptographic standard library". It
> +      supports Python 2.7, Python 3.5+, and PyPy 5.4+.
> +    '';
> +    homepage = "https://github.com/pyca/cryptography";
> +    changelog = "https://cryptography.io/en/latest/changelog/#v"
> +      + replaceStrings [ "." ] [ "-" ] version;
> +    license = with licenses; [ asl20 bsd3 psfl ];
> +    maintainers = with maintainers; [ SuperSandro2000 ];

I doubt they want to maintain this outdated version,
```suggestion
    maintainers = with maintainers; [ ];
```
