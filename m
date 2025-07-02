From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Wed, 02 Jul 2025 12:05:52 +0000
Message-ID: <421750.c3027624152@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3027624152
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally not _opposed_ to including it in a wrapper by default, but let's discuss the other options you already have first:

- [`zed-editor-fhs`](https://search.nixos.org/packages?channel=25.05&show=zed-editor-fhs&from=0&size=50&sort=relevance&type=packages&query=zed-editor-fhs), which will work with the automatically downloaded language server
- home-manager's [`programs.zed-editor.extraPackages`](https://home-manager.dev/manual/25.05/options.xhtml#opt-programs.zed-editor.extraPackages), which could be requested to include this language server as a default (thoughts @libewa?)

We could also consider adding a similar `programs.zed-editor` module to NixOS that includes an `extraPackages` option with the most common language servers prefilled, instead of making the package output a wrapper by default.
