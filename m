From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] munge: Fix installation paths
Date: Thu, 13 Jun 2024 11:26:06 +0000
Message-ID: <319401.rc1638046865@nixpkgs.nixlore.dev>
In-Reply-To: <319401.patch.2660d70e024f@nixpkgs.nixlore.dev>
References: <319401@nixpkgs.nixlore.dev> <319401.patch.2660d70e024f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319401#discussion_r1638046865
X-GitHub-Login: markuskowa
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

I am not sure what the purpose of `localstatedir`, `runstatedir` and `sysconfdir` is here. The installer just creates empty directories for these in `$out`. If it is just to avoid the installer accessing paths like /etc, /var, ... can we just direct these to to a dummy location so we do not have these empty directories in `$out`?
