From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 16:48:39 +0000
Message-ID: <278750.rc1453700411@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1453619752@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1453619752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1453700411
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sleuthkit/scalpel";
> +    description = "Recover files based on their headers, footers and internal data structures, based on Foremost";
> +    mainProgram = "scalpel";
> +    maintainers = with maintainers; [ shard7 ];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ fromSource binaryNativeCode ];

@a-n-n-a-l-e-e I thought [some of these files](https://github.com/sleuthkit/scalpel/tree/master/pthreads-win32) were needed as libs (especially [libpthreadGC2.a](https://github.com/sleuthkit/scalpel/blob/master/pthreads-win32/libpthreadGC2.a) and [libpthreadGCE2.a](https://github.com/sleuthkit/scalpel/blob/master/pthreads-win32/libpthreadGCE2.a). I'm going to check again.

Also, is it normal, that when I try building with the updated changes for the derivation, I get:
`cc1plus: error: '-Wno-error=reserved-user-defined-literal': no option '-Wreserved-user-defined-literal'` ?
