From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:14:14 +0000
Message-ID: <346043.rc1786116112@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786116112
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/patches/0001-darwin-compatibility.patch b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/patches/0001-darwin-compatibility.patch
> @@ -0,0 +1,137 @@
> [...]
> ++++ b/usbuf.h	2024-09-04 20:13:26.469610458 -0400
> +@@ -33,6 +33,50 @@
> +
> + #include <sys/_types.h>
> +
> ++#include <stdarg.h>
> ++
> ++#define sbuf_new usbuf_new

Would be nice if we could do this remapping at linking time instead, but IIRC there were issues with that, so this is okay. I hope it doesn’t cause issues when Apple update their copy to a different ABI.
