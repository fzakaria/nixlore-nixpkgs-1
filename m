From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronutils: init at 1.10
Date: Wed, 31 Jan 2024 11:11:06 +0000
Message-ID: <279001.rc1472671108@nixpkgs.nixlore.dev>
In-Reply-To: <279001.patch.3695cacfc5e8@nixpkgs.nixlore.dev>
References: <279001@nixpkgs.nixlore.dev> <279001.patch.3695cacfc5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279001#discussion_r1472671108
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronutils/package.nix b/pkgs/by-name/cr/cronutils/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    make install DESTDIR=$out prefix=
> +
> +    runHook postInstall
> +  '';

```suggestion
  makeFlags = ["DESTDIR=$(out)" "prefix="];
```
