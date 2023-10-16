From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmbasic: init at unstable-2022-12-18
Date: Mon, 16 Oct 2023 04:19:00 +0000
Message-ID: <261153.rc1360087093@nixpkgs.nixlore.dev>
In-Reply-To: <261153.rc1359800116@nixpkgs.nixlore.dev>
References: <261153@nixpkgs.nixlore.dev> <261153.rc1359800116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261153#discussion_r1360087093
X-GitHub-Login: cafkafk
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

I went with:
```diff
-      echo '#!${finalAttrs.finalPackage.interpreter}' > helloI.bas;
+      echo '#!${lib.getExe finalAttrs.finalPackage}' > helloI.bas;
```
