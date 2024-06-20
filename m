From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munge: Fix installation paths
Date: Thu, 20 Jun 2024 06:33:17 +0000
Message-ID: <319401.rc1647032186@nixpkgs.nixlore.dev>
In-Reply-To: <319401.rc1638046865@nixpkgs.nixlore.dev>
References: <319401@nixpkgs.nixlore.dev> <319401.rc1638046865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319401#discussion_r1647032186
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/munge/default.nix b/pkgs/tools/security/munge/default.nix
> @@ -1,42 +1,73 @@
> [...]
> +    # Cross-compilation fixes
>      "--with-libgcrypt-prefix=${libgcrypt.dev}"
>      # workaround for cross compilation: https://github.com/dun/munge/issues/103
>      "ac_cv_file__dev_spx=no"
>      "x_ac_cv_check_fifo_recvfd=no"
>    ];
>  
> +  installFlags = [

Oops, I previously pushed `echo rmdir`. Fixed now and double checked that the directories are removed.
