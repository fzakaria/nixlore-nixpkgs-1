From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iwe: init at 0.0.17
Date: Wed, 05 Feb 2025 23:54:41 +0000
Message-ID: <379477.c2638297232@nixpkgs.nixlore.dev>
In-Reply-To: <379477@nixpkgs.nixlore.dev>
References: <379477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379477#issuecomment-2638297232
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phrmendes It looks like `$out/bin/` contains only the `iwe` binary for the cli, but it would also be useful to have the lsp server binary `iwes` for editor integration. Currently your `src` only contains the `iwe` crate, so I would suggest switching from `fetchCrate` to `fetchFromGitHub` to get the entire repository and then setting `cargoBuildFlags` to something like `[ "--package=iwe" "--package=iwes" ]` to only build these two crates.
