From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel 6.6
Date: Tue, 31 Oct 2023 21:53:55 +0000
Message-ID: <264313.c1788089919@nixpkgs.nixlore.dev>
In-Reply-To: <264313@nixpkgs.nixlore.dev>
References: <264313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264313#issuecomment-1788089919
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the effects seem similar, but on NixOS's `/proc/config.gz`, `# CONFIG_DRM_SIMPLEDRM is not set`;

OTOH, diff'ing 6.5 and 6.6's configs, I see `# CONFIG_FRAMEBUFFER_CONSOLE_DETECT_PRIMARY is not set` only in the later, which may be caused by this big FB refactor in 6.6 (e.g. torvalds/linux@bb6c4507fe825f1b4904fc3ffd329ab196c5e645), which affected Kconfig default options detection and may have gotten that option disabled in our config.

I'm rebuilding 6.6 now with `structuredExtraConfig`, to see if this fixes the issue.

Edit: unfortunately, enabling that option didn't fix the issue
Edit 2: it did fix it, together with DRM_FBDEV_EMULATION; see my comment below
