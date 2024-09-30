From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: `lib.nixpkgs.mkPkgs`
Date: Mon, 30 Sep 2024 13:16:06 +0000
Message-ID: <345459.c2383164692@nixpkgs.nixlore.dev>
In-Reply-To: <345459@nixpkgs.nixlore.dev>
References: <345459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345459#issuecomment-2383164692
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I can not do `pkgs = import nixpkgs { <custom_config_here>}` in a flake, when evaluating in restricted mode (e.g. with Hydra). I need to at least add `allowed-uris = "github:"` to my nix.conf (related https://github.com/NixOS/nix/issues/7098).

I assume that `mkPkgs` would bypass that issue, by using `pkgs = nixpkgs.lib.nixpkgs.mkPkgs { <custom_config_here>}`  instead, since the import would happen inside nixpkgs and not my own flake?
