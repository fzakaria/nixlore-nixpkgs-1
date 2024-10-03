From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:13:37 +0000
Message-ID: <346043.rc1786115308@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786115308
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/patches/0001-darwin-compatibility.patch b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/patches/0001-darwin-compatibility.patch
> @@ -0,0 +1,137 @@
> [...]
> +@@ -96,6 +96,18 @@
> + #define	SBUF_MAXEXTENDINCR	4096
> + #endif
> +
> ++/* Per https://cgit.freebsd.org/src/commit/?id=8fa6abb6f4f64f4f23e2920e2aea7996566851a4 */
> ++#define roundup2 __builtin_align_up
> ++/* From https://cgit.freebsd.org/src/tree/sys/sys/cdefs.h?id=8fa6abb6f4f64f4f23e2920e2aea7996566851a4 */
> ++#define __predict_false(exp) __builtin_expect((exp),0)

Should either ditch these comments or uncomment them and remove the definitions from the `meson.build`.
