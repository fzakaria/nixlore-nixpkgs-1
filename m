From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-lsp: add `ocamlformat-rpc` to `$PATH`
Date: Fri, 09 May 2025 04:26:59 +0000
Message-ID: <404965.c2865061384@nixpkgs.nixlore.dev>
In-Reply-To: <404965@nixpkgs.nixlore.dev>
References: <404965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404965#issuecomment-2865061384
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to make modifications that make this seem like an even bigger hack: what is needed is `ocamlformat-rpc` & _not_ `ocamlformat` on the `$PATH` where `ocamlPacakges.ocamlformat` exposes both. If both exist on the `$PATH` the LSP will start formatting all files with `ocamlformat` without a way to disable it. Like a `ocamlformat-rpc-lib` should there be `ocamlformat-rpc-bin`?

Honestly, this is an issue upstream should resolve in the long run IMO, but that isn’t the state we are in.
