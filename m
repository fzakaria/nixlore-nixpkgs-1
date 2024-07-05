From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafanaPlugins: use API to generate plugins.nix
Date: Fri, 05 Jul 2024 18:04:56 +0000
Message-ID: <272033.c2211235648@nixpkgs.nixlore.dev>
In-Reply-To: <272033@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033#issuecomment-2211235648
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also default the plugins to unfree and provide overrides

Since free packages are cached by hydra, and in nixos we haven't reached a consensus even regarding caching unfree-redistributable (https://github.com/NixOS/nixpkgs/issues/83884), it makes sense to avoid any problems and consider plugin to be unfree until proven free.

Information about license can be obtained by fetching single plugin JSON (E.g https://grafana.com/api/plugins/quickwit-quickwit-datasource), there we can see a link to the license, but to convert this license to nix expression, this link needs to be fetched (Which isn't always possible, because it is not always pointing to github), and then it needs to be somehow parsed, which is too much for nixpkgs I think
