From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rutabaga_gfx: fix build on Darwin
Date: Sun, 24 Mar 2024 09:50:36 +0000
Message-ID: <298441.c2016754256@nixpkgs.nixlore.dev>
In-Reply-To: <298441@nixpkgs.nixlore.dev>
References: <298441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298441#issuecomment-2016754256
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was confused by this, because gfxstream is not supposed to depend on libdrm.  But it seems that the version we have packaged (which we can't upgrade right now because newer versions are [broken](https://lore.kernel.org/qemu-devel/wxhk5mcmsx2geak75py5ck6u5iis4vffmf7eekfjdyt65ol5qd@imbt42hgvgta/)) does unconditionally depend on DRM.  Perhaps we could just backport the [upstream patch](https://android.googlesource.com/platform/hardware/google/gfxstream/+/a8df2a3eb099b419a7b3638e68ea30b4cffb751b%5E%21/) that makes it optional?  It doesn't look too complicated…
