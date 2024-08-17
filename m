From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustlings: init at 6.2.0
Date: Sat, 17 Aug 2024 23:07:29 +0000
Message-ID: <334610.rc1720847796@nixpkgs.nixlore.dev>
In-Reply-To: <334610.patch.bc9cbcde0ec2@nixpkgs.nixlore.dev>
References: <334610@nixpkgs.nixlore.dev> <334610.patch.bc9cbcde0ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334610#discussion_r1720847796
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustlings/package.nix b/pkgs/by-name/ru/rustlings/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [
> +    cargo
> +    rustc
> +    clippy
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/rustlings --prefix PATH : ${lib.makeBinPath [ cargo ]}

Is rustlings dependant on one specific version of the cargo executable or will any do?

If the latter is the case,

```suggestion
    wrapProgram $out/bin/rustlings --suffix PATH : ${lib.makeBinPath [ cargo ]}
```

would be better as it'd otherwise violate the principle of least surprise.
