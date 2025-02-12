From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Wed, 12 Feb 2025 22:17:41 +0000
Message-ID: <380725.rc1953480608@nixpkgs.nixlore.dev>
In-Reply-To: <380725.rc1951723757@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev> <380725.rc1951723757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#discussion_r1953480608
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safestringlib/package.nix b/pkgs/by-name/sa/safestringlib/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    sed -i 's/memset_s/memset8_s/g' safeclib/memset16_s.c
> +    sed -i 's/memset_s/memset8_s/g' safeclib/memset32_s.c
> +    sed -i 's/memset_s/memset8_s/g' safeclib/memset_s.c
> +    sed -i 's/memset_s/memset8_s/g' safeclib/wmemset_s.c
> +    sed -i 's/ memset_s/ memset8_s/g' unittests/*.c
> +    sed -i '/:test_wmemset_s.c/d' unittests/CMakeLists.txt
> +  '';
> +

Thanks for the follow-up.
Unfortunately, it now fails with `error: conflicting types for 'memset_s'`.
Full logs: https://paste.glepage.com/raw/monkey-parrot-bear
