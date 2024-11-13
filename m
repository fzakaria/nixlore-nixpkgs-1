From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: only use squashfs threads=multi on supported kernels
Date: Wed, 13 Nov 2024 04:57:03 +0000
Message-ID: <342905.c2472377026@nixpkgs.nixlore.dev>
In-Reply-To: <342905@nixpkgs.nixlore.dev>
References: <342905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342905#issuecomment-2472377026
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I found this kind of unfortunate building a custom kernel config. I had to specifically turn on `CONFIG_SQUASHFS_CHOICE_DECOMP_BY_MOUNT` so it would install again. Otherwise the installer inexplicably fails because there is no `/dev/loop0` and the squashfs cannot be mounted.
