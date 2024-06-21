From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerotierone: fix darwin build
Date: Fri, 21 Jun 2024 13:21:37 +0000
Message-ID: <321509.rc1648958174@nixpkgs.nixlore.dev>
In-Reply-To: <321509.patch.245a3c31474b@nixpkgs.nixlore.dev>
References: <321509@nixpkgs.nixlore.dev> <321509.patch.245a3c31474b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321509#discussion_r1648958174
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/0001-darwin-disable-link-time-optimization.patch b/pkgs/tools/networking/zerotierone/0001-darwin-disable-link-time-optimization.patch
> @@ -0,0 +1,32 @@
> [...]
> +--- a/make-mac.mk
> ++++ b/make-mac.mk
> +@@ -84,7 +84,7 @@ ifeq ($(ZT_DEBUG),1)
> + node/Salsa20.o node/SHA512.o node/C25519.o node/Poly1305.o: CFLAGS = -Wall -O2 -g $(INCLUDES) $(DEFS)
> + else
> + 	CFLAGS?=-Ofast -fstack-protector-strong
> +-	CFLAGS+=$(ARCH_FLAGS) -Wall -flto -fPIE -mmacosx-version-min=$(MACOS_VERSION_MIN) -DNDEBUG -Wno-unused-private-field $(INCLUDES) $(DEFS)
> ++	CFLAGS+=$(ARCH_FLAGS) -Wall -fPIE -mmacosx-version-min=$(MACOS_VERSION_MIN) -DNDEBUG -Wno-unused-private-field $(INCLUDES) $(DEFS)

I believe this is needed because `cargo build` doesn't do link time optimization, but I am unsure how to enable it.
