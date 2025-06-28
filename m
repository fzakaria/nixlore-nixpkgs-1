From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Sat, 28 Jun 2025 03:42:54 +0000
Message-ID: <420513.c3014909621@nixpkgs.nixlore.dev>
In-Reply-To: <420513@nixpkgs.nixlore.dev>
References: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513#issuecomment-3014909621
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information: It seems that (version numbers are rough guesses) bindfs < 0.18 has an incompatibility with fuse3 > 3.17: https://github.com/mpartel/bindfs/issues/159

Fuse was updated in the staging cycle: #398500

But the bindfs update fell through the cracks due to build failure on darwin: #398248

We should get #398248 through, which should fix these issues.
