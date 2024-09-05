From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Thu, 05 Sep 2024 19:29:22 +0000
Message-ID: <303074.c2332484216@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2332484216
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue resurrection time!

From what I can untangle from the mess of the intel GPU stack, switching to `libvpl` in ffmpeg should *not* drop support for older hardware supported by `libmfx`, as `libvpl` should dispatch to the Media SDK when needed. This is mentioned by @PJungkamp in [this comment](https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2156459819), and I'm wondering, if someone can test this and confirm. If so, I'd say we're good to enable `libvpl` instead of `libmfx`.
