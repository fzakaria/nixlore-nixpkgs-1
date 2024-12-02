From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 16:02:30 +0000
Message-ID: <361114.rc1866117631@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2473112944@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2473112944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866117631
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +    "exec"
> +  ];
> +
> +  unlinkCommand = link: ''find "${path}/${link.dst or ""}" -type l -lname "${link.src}" -delete'';
> +  linkCommand = link: ''
> +    mkdir -p ./${link.dst or ""};
> +    lndir -silent ${link.src} "./${link.dst or ""}"
> +  '';

```suggestion
  linkCommand = { src, dst ? ""}: ''
    mkdir -p ./${dst}; 
    ${lndir} -silent ${src} "./${dst}"
  '';
```
