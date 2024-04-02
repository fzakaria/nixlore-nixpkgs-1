From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: build with qt6 and KDE support
Date: Tue, 02 Apr 2024 09:58:33 +0000
Message-ID: <300720.rc1547535403@nixpkgs.nixlore.dev>
In-Reply-To: <300720.rc1546663882@nixpkgs.nixlore.dev>
References: <300720@nixpkgs.nixlore.dev> <300720.rc1546663882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300720#discussion_r1547535403
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32484,7 +32484,9 @@ with pkgs;
>  
>    khard = callPackage ../applications/misc/khard { };
>  
> -  kid3 = libsForQt5.callPackage ../applications/audio/kid3 { };
> +  kid3 = qt6Packages.callPackage ../applications/audio/kid3 { };
> +
> +  kid3-qt = qt6Packages.callPackage ../applications/audio/kid3 { withKDE = false; };

I get your point, it's just that the names typically show what is included in case of multiple variations and typically not what is *not* included.

`kid3` also has a cli option, so if we wanted to make it *really* obvious, we could do 3:

```
kid3-cli
kid3-kde
kid3-qt
```

And then do `kid3 = kid3-kde`;
