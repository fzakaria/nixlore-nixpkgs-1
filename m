From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensuperclone: init at 2.4.1
Date: Sat, 03 Feb 2024 13:03:21 +0000
Message-ID: <279900.rc1477062529@nixpkgs.nixlore.dev>
In-Reply-To: <279900.patch.712b3988accf@nixpkgs.nixlore.dev>
References: <279900@nixpkgs.nixlore.dev> <279900.patch.712b3988accf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279900#discussion_r1477062529
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensuperclone/package.nix b/pkgs/by-name/op/opensuperclone/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    gettext
> +    gtk3
> +    libconfig
> +    libusb1
> +    libusb-compat-0_1
> +  ];
> +
> +  cmakeFlags = [ "-DGIT_REVISION=nixpkgs" ];

```suggestion
  cmakeFlags = [ 
    (lib.cmakeOption "GIT_REVISION" "nixpkgs") 
  ];
```
