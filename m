From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db4: fix configure with llvm
Date: Sun, 23 Jun 2024 07:34:33 +0000
Message-ID: <320187.rc1649986370@nixpkgs.nixlore.dev>
In-Reply-To: <320187.patch.227afde6d8ee@nixpkgs.nixlore.dev>
References: <320187@nixpkgs.nixlore.dev> <320187.patch.227afde6d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320187#discussion_r1649986370
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/db-4.8.nix b/pkgs/development/libraries/db/db-4.8.nix
> @@ -9,6 +9,8 @@ import ./generic.nix (args // {
>      ./darwin-mutexes-4.8.patch
>    ];
>  
> +  drvArgs.configureFlags = lib.optional (targetPlatform.useLLVM or false) "--with-mutex=POSIX/pthreads";

```suggestion
  drvArgs.configureFlags = lib.optionals (targetPlatform.useLLVM or false) [ "--with-mutex=POSIX/pthreads" ];
```
