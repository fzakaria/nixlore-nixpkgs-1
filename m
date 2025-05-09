From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fromager: init at 0.46.1; elfdeps: init at 0.2.0
Date: Fri, 09 May 2025 23:09:43 +0000
Message-ID: <405570.rc2082606491@nixpkgs.nixlore.dev>
In-Reply-To: <405570.patch.c1468c8f4261@nixpkgs.nixlore.dev>
References: <405570@nixpkgs.nixlore.dev> <405570.patch.c1468c8f4261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405570#discussion_r2082606491
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfdeps/package.nix b/pkgs/by-name/el/elfdeps/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    export PATH=$PATH:$out/bin
> +  '';
> +
> +  # tests assume that sys.executable is an ELF object
> +  doCheck = !stdenv.hostPlatform.isDarwin;

From reading the comment, it probly makes more sense to use `isElf`
```suggestion
  doCheck = stdenv.hostPlatform.isElf;
```
