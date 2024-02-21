From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Wed, 21 Feb 2024 01:30:37 +0000
Message-ID: <290280.rc1496753867@nixpkgs.nixlore.dev>
In-Reply-To: <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev> <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#discussion_r1496753867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace "out = sbd" "sbd = sbd" \
> +      --replace \$\(out\) \$\(sbd\)
> +  '';
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"

```suggestion
    "PREFIX=${placeholder "out"}"
```
if you use placeholder here you can remove `postPatch` as `out` will not conflict with what is used in the Makefile
