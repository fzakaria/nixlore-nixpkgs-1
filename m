From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cups browsed 2.x
Date: Fri, 27 Sep 2024 09:58:24 +0000
Message-ID: <338374.rc1778359135@nixpkgs.nixlore.dev>
In-Reply-To: <338374.patch.09cfe983c20a@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev> <338374.patch.09cfe983c20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374#discussion_r1778359135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    "CUPS_SERVERROOT=$(out)/etc/cups"
> +  ];
> +
> +  postConfigure = ''
> +    # Ensure that bannertopdf can find the PDF templates in
> +    # $out. (By default, it assumes that cups and cups-filters are
> +    # installed in the same prefix.)
> +    substituteInPlace config.h --replace ${cups.out}/share/cups/data $out/share/cups/data

```suggestion
    substituteInPlace config.h \
      --replace-fail ${cups.out}/share/cups/data $out/share/cups/data
```
