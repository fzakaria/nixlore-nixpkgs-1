From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmbasic: init at unstable-2022-12-18
Date: Sun, 15 Oct 2023 07:22:22 +0000
Message-ID: <261153.rc1359800116@nixpkgs.nixlore.dev>
In-Reply-To: <261153.patch.721c07b75082@nixpkgs.nixlore.dev>
References: <261153@nixpkgs.nixlore.dev> <261153.patch.721c07b75082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261153#discussion_r1359800116
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmbasic/package.nix b/pkgs/by-name/cb/cbmbasic/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      echo 'PRINT"Hello, World!"' >> hello.bas;
> +      chmod +x hello.bas
> +
> +      diff -U3 --color=auto <(cbmbasic ./hello.bas) <(echo -e "Hello, World!\r");
> +
> +      touch $out;
> +    '';
> +    interpreter = "${finalAttrs.finalPackage}/bin/cbmbasic";

```suggestion
    interpreter = lib.getExe finalAttrs.finalPackage;
```

Recalled that this is possible

Using `getExe` could completely replace `passthru.interpreter` but having a `.interpreter` is a common attr in interpreter packages, maybe because there used to be no getExe(added in ~2021)?
