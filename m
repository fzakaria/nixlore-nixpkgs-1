From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:05:23 +0000
Message-ID: <346043.rc1786843936@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786120955@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786120955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786843936
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/patches/0001-darwin-compatibility.patch b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/patches/0001-darwin-compatibility.patch
> @@ -0,0 +1,137 @@
> [...]
> + struct sbuf;
> + typedef int (sbuf_drain_func)(void *, const char *, int);
> +
> +@@ -46,17 +90,17 @@
> + 	int		 s_error;	/* current error code */
> + 	ssize_t		 s_size;	/* size of storage buffer */
> + 	ssize_t		 s_len;		/* current length of string */
> +-#define	SBUF_FIXEDLEN	0x00000000	/* fixed length buffer (default) */

I’m trying to match what Apple does in the SDK version of this header.
