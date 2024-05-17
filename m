From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Fri, 17 May 2024 14:47:27 +0000
Message-ID: <310701.rc1605131726@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1605131726
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    "zotify.loader"
> +    "zotify.playlist"
> +    "zotify.podcast"
> +    "zotify.termoutput"
> +    "zotify.track"
> +    "zotify.utils"
> +    "zotify.zotify"
> +  ];

If the import of `zotify` fails then `zotify.album`, `zotify.app`, etc. will fail too. 

```suggestion
  pythonImportsCheck = [
    "zotify"
  ];
```

Checking the import of `zotify.album`, `zotify.app`, etc. would make sense if they depend on optional dependencies or have other requirements.
