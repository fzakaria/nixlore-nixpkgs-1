From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] postgresql: more cleanup
Date: Sun, 10 Mar 2024 17:26:17 +0000
Message-ID: <293996.rc1518903544@nixpkgs.nixlore.dev>
In-Reply-To: <293996.patch.81201ce88947@nixpkgs.nixlore.dev>
References: <293996@nixpkgs.nixlore.dev> <293996.patch.81201ce88947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293996#discussion_r1518903544
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -284,7 +284,9 @@ let
>        # resulting LLVM IR isn't platform-independent this doesn't give you much.
>        # In fact, I tried to test the result in a VM-test, but as soon as JIT was used to optimize
>        # a query, postgres would coredump with `Illegal instruction`.
> -      broken = jitSupport && (stdenv.hostPlatform != stdenv.buildPlatform);
> +      broken = (jitSupport && stdenv.hostPlatform != stdenv.buildPlatform)
> +        # Allmost all tests fail FATAL errors for v12 and v13
> +        || (jitSupport && stdenv.hostPlatform.isMusl && olderThan "14");

After marking `pkgsMusl.postgresql_12_jit` and `pkgsMusl.postgresql_13_jit` as broken here (which they currently are), I realized that those builds were fixed in #294504 / d5ab5216debe155f216e255d28921038fb482325. I don't really know why, though.
