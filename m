From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cope: init at 0-unstable-2024-03-27
Date: Thu, 18 Apr 2024 17:35:32 +0000
Message-ID: <304918.rc1571138863@nixpkgs.nixlore.dev>
In-Reply-To: <304918.r2008564191@nixpkgs.nixlore.dev>
References: <304918@nixpkgs.nixlore.dev> <304918.r2008564191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304918#discussion_r1571138863
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cope/default.nix b/pkgs/tools/misc/cope/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rm -r $out/lib/perl5/site_perl/${perl.version}/auto
> +  '';
> +
> +  meta = with lib; {
> +    description = "A colourful wrapper for terminal programs";
> +    homepage = "https://github.com/deftdawg/cope";
> +    license = with licenses; [ artistic1 gpl1Plus ];
> +    maintainers = with maintainers; [ deftdawg ];

```suggestion
    license = with lib.licenses; [ artistic1 gpl1Plus ];
    maintainers = with lib.maintainers; [ deftdawg ];
```

You'll also need to add yourself to `maintainers/maintainer-list.nix` first, in a separate commit
