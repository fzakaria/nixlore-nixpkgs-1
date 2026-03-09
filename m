From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Mon, 09 Mar 2026 06:42:36 +0000
Message-ID: <302300.c4021505157@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-4021505157
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS typically avoids changing upstream kernel performance defaults unless the user explicitly opts into a different policy.

Since the kernel default for ZRAM_DEF_COMP is lzo-rle, changing it to zstd introduces a distro policy decision where previously NixOS deferred to upstream behavior.

The kernel developers benchmarked this and purposefully chose lzo-rle because of the best balance.

Most distributions either keep the kernel default (lzo-rle) or explicitly choose a faster compressor such as lz4 (<strike>arch</strike>).

Would a change to default be accepted?
