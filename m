From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qemu
Date: Tue, 24 Sep 2024 13:31:48 +0000
Message-ID: <344013.c2371288192@nixpkgs.nixlore.dev>
In-Reply-To: <344013@nixpkgs.nixlore.dev>
References: <344013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344013#issuecomment-2371288192
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   flakelight-darwin.url = "github:cmacrae/flakelight-darwin";

This does not have `follows` and uses nixpkgs from 3 weeks ago (around the time that `qemu` build failure happened):
https://github.com/cmacrae/flakelight-darwin/blob/3e211e1cf6e4b08e1669dd96db911809c027f273/flake.lock#L48
But after looking, it seems to take `nixpkgs` in some other input there.
You probably want `follows` there with something that uses your pinned nixpkgs (`nix-darwin` and `flakelight` ?)
