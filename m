From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Sun, 30 Nov 2025 10:04:17 +0000
Message-ID: <414299.rc2573557723@nixpkgs.nixlore.dev>
In-Reply-To: <414299.rc2573260397@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.rc2573260397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2573557723
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff b/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff
> @@ -0,0 +1,315 @@
> [...]
> ++        p = find_a_file (&path, c_file_name, X_OK);
> ++    }
> ++
> ++  if (p)
> ++    c_file_name = p;
> ++
> ++  if (c_file_name) {
> ++    is_cross_compiler = strncmp(basename(c_file_name), target_machine, strlen(target_machine)) == 0;

> I wonder why you need `libssp`. Just to make sure it builds? Otherwise `musl` should use it's facility to implement `ssp` primitives:

I was building `netbsd.fts` on llvm-native musl against https://github.com/NixOS/nixpkgs/pull/463395, and that failed to include `ssp/ssp.h`. There might be more things going on, but i figured i'd just try and see what happens if i give it ssp.

But even then, gcc 15 ng *should* work on musl, even if my use case here turns out to be bogus and some other issue.
