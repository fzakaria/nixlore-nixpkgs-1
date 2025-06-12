From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 12 Jun 2025 06:24:38 +0000
Message-ID: <413785.c2965271587@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2965271587
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec @qweered

I have set `--update=false` by default. I am going to assume this disables the update checks, but there is no documentation around it. `--no-update` was also used previously, but I am going to assume that it didn't work since `--update=false` was added later on in https://github.com/NixOS/nixpkgs/commit/dc762028136ec486f064f1c8240e635c88717c4b.

https://github.com/NixOS/nixpkgs/compare/8f156e3a5c4df23218c2ebffd9e4ba8735a4e0e7..9749e6bf7664cfbdefc877578ef0c0e455c0da86

---

> Just for completeness in testing, can you say which desktop and x11 or Wayland?

My testing was done on Plasma X11. The VSCode generic builder seems to already take care of the Wayland support:

https://github.com/NixOS/nixpkgs/blob/9749e6bf7664cfbdefc877578ef0c0e455c0da86/pkgs/applications/editors/vscode/generic.nix#L293

As per GTK and Qt testing, I believe this is mostly handled by the application itself and not the packaging. Given that Cursor is based on VSCode, I think it will work just fine, especially since the generic builder is battle-tested across VSCode and its forks.
