From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-sync-server: init at 2.1.2, nixos/lx-music-sync-server: init module
Date: Wed, 15 May 2024 00:13:50 +0000
Message-ID: <311637.c2111359825@nixpkgs.nixlore.dev>
In-Reply-To: <311637@nixpkgs.nixlore.dev>
References: <311637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311637#issuecomment-2111359825
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This program by default writes data and logs to `/nix/store`. Is it necessary to specifying a writable path for it?

The Nix store should always be read-only. Mutable data _needs_ to be elsewhere.

(If your personal Nix store isn't generally read-only, I'd highly recommend making it so in your setup. Only Nix tooling should be modifying the Nix store.)

> In addition, I have completed a NixOS module for it. Shall I add the corresponding module to this PR?

AFAIK, bundling a package submission with its module is fine, as long as your branch has one commit for each and you're fine with the package not landing upstream while the module is being reviewed.

***

Also, note that your commit is based of Nixpkgs from 3 weeks ago. In the future, you may want to rebase onto the latest upstream commit before pushing commits.
