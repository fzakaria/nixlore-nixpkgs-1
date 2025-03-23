From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xf86videovmware: fix 3d support with mesa
Date: Sun, 23 Mar 2025 19:31:49 +0000
Message-ID: <392492.c2746381306@nixpkgs.nixlore.dev>
In-Reply-To: <392492@nixpkgs.nixlore.dev>
References: <392492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392492#issuecomment-2746381306
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, this is very bad and we should not be shipping this. We should probably drop the DDX and just use `modesetting`.

@K900 Well for me there is currently no obvious best solution. While `modesetting` is as fast as the xf86videovmware driver it has two main disadvantages for me:
- no autoresize support: e.g. if you resize the vmware window then the xf86videovmware driver does automatically resize the guest resolution while the modesetting does not.
- noticable input lag from time to time: e.g. you type something, then it freezes, you of course type more stuff in between and then it applies everything creating a big mess.

Switching to Wayland is neither an option because it does [not support copy-paste](https://github.com/vmware/open-vm-tools/issues/721). So I would like to continue to support the xfx86videovmware for some time.

What is the current disadvantage of supporting it at the moment?
