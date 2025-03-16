From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gnucash: Build from existing gnucash package
Date: Sun, 16 Mar 2025 14:31:52 +0000
Message-ID: <387100.r2688713299@nixpkgs.nixlore.dev>
In-Reply-To: <387100@nixpkgs.nixlore.dev>
References: <387100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387100#pullrequestreview-2688713299
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution, tested working with the env var workarounds you described.

I feel like we should fix the segfault issue or at least find a way to surface the issue to users before merging this. One way I can think of is by just patching  `__init__.py` to set the envvars itself if not set. More elegant solutions welcome.

The gnucash closure already contains python (via webkitgtk->gstreamer). I think we should enable the bindings by default, given that we're not losing anything & we can avoid a rebuild in the default python case.
