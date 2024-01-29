From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Mon, 29 Jan 2024 19:38:24 +0000
Message-ID: <284812.rc1470109079@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.2881fc236c21@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.2881fc236c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1470109079
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nist-feed/package.nix b/pkgs/by-name/ni/nist-feed/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace nist-feed \
> +      --replace "/usr/local/bin/nist-feed" $out/bin/nist-feed
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 nist-feed -D $out/bin/nist-feed

nit: 	the write bit is redundant, considering the nix store is read only. The `-D` is specified two times.

```suggestion
    install -Dm555 nist-feed $out/bin/nist-feed
```
