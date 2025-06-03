From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Tue, 03 Jun 2025 15:38:00 +0000
Message-ID: <413480.rc2124272040@nixpkgs.nixlore.dev>
In-Reply-To: <413480.patch.78c34e97c661@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev> <413480.patch.78c34e97c661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#discussion_r2124272040
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  preBuild = ''
> +    ldflags+=" -X main.commit=$(cat commit)"

question:

Using finalAttrs.src.rev seems like an easy way to get the version. However, is this trick really used for version numbers?

```console
> ./results/boring-x86_64-linux/bin/boring version
boring 0.11.4
```

https://github.com/alebeck/boring/blob/b98c1b492cb2ad1cf90449eaaffdbce0d1054a89/cmd/boring/main.go#L84-L93

Is the commit revision only applied if no version number is present? If so, we can simply remove this ldflag.
