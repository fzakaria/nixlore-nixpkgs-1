From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-sh: init at 2.4.0
Date: Wed, 04 Sep 2024 11:50:33 +0000
Message-ID: <339289.rc1743629549@nixpkgs.nixlore.dev>
In-Reply-To: <339289.patch.c6fce22c09b1@nixpkgs.nixlore.dev>
References: <339289@nixpkgs.nixlore.dev> <339289.patch.c6fce22c09b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339289#discussion_r1743629549
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swift-sh/package.nix b/pkgs/by-name/sw/swift-sh/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Easily script with third-party Swift dependencies.";
> +    homepage = "https://github.com/mxcl/swift-sh/tree/2.4.0";
> +    license = licenses.unlicense;
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = [ maintainers.jaekong ];
> +  };

```suggestion
  meta = {
    description = "Easily script with third-party Swift dependencies.";
    homepage = "https://github.com/mxcl/swift-sh";
    license = lib.licenses.unlicense;
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    maintainers = with lib.maintainers; [ jaekong ];
  };
```

As suggested in #208242 .
