From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 06:47:00 +0000
Message-ID: <265935.rc1386083041@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1386009984@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1386009984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386083041
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -408,14 +409,28 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
> [...]
> +      # Silence errors related to use of implicitly declared library functions and implicit ints,
> +      # which can cause unwanted `configure` feature detection failures.
> +      "-Wno-error=implicit-function-declaration"
> +      "-Wno-error=implicit-int"
> +    ] ++ lib.optionals (is7 && langFortran) [
> +      "-Wno-unused-command-line-argument"
> +    ]
> +  );

While it’s not Darwin-specific, Darwin is the primary user of clang and was updated to clang 16 this staging cycle. This particular patch was prompted by potential issues I noticed while reviewing `config.log`, but I wasn’t at the point of being able to build GCC at the time, so it may be that it’s not actually necessary. I’m reviewing and building the affected versions to confirm.
