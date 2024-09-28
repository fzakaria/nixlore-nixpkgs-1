From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrq: init at 0.3.5
Date: Sat, 28 Sep 2024 18:56:09 +0000
Message-ID: <345123.rc1779737460@nixpkgs.nixlore.dev>
In-Reply-To: <345123.patch.7d3dae09263c@nixpkgs.nixlore.dev>
References: <345123@nixpkgs.nixlore.dev> <345123.patch.7d3dae09263c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345123#discussion_r1779737460
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrq/package.nix b/pkgs/by-name/qr/qrq/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "DESTDIR=${builtins.placeholder "out"}"
> +  ];
> +
> +  prePatch = ''
> +    cd src
> +    substituteInPlace qrq.c --replace-fail '[80]' '[4000]'
> +    substituteInPlace qrq.c --replace-fail '80,' '4000,'
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace src/qrq.c \
      --replace-fail '[80]' '[4000]' \
      --replace-fail '80,' '4000,'
  '';
```
