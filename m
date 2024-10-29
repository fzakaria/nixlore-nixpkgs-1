From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mvt: init at 2.5.4
Date: Tue, 29 Oct 2024 15:33:40 +0000
Message-ID: <350078.rc1821068382@nixpkgs.nixlore.dev>
In-Reply-To: <350078@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078#discussion_r1821068382
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iOSbackup/default.nix b/pkgs/development/python-modules/iOSbackup/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "iOSbackup" ];
> +
> +  meta = {
> +    description = "Reads and extracts files from password-encrypted iOS backups";
> +    homepage = "https://github.com/avibrazil/iOSbackup";
> +    license = lib.licenses.lgpl2;

There is no statement about `LGPLv2+` upstream, thus we should assume that it's `LGPL2`-only.

```suggestion
    license = lib.licenses.lgpl2Only;
```
