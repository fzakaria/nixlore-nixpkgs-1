From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Sun, 14 Jan 2024 10:23:09 +0000
Message-ID: <280767.c1890910054@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-1890910054
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct approach is packaging the nodes purely with dream2nix or node2nix, then symlinking that pure, derivation based `node_modules` folder into the path for node-red. Anything else is just bound to run into dependency issues. You can't just give NPM everything it could possibly want or need at runtime.

I'm doing something like that here https://github.com/nix-how/ming

Firstly, I'm reproducing a node using dream2nix:

https://github.com/nix-how/ming/blob/0a91236e7c90dfdd8b306f41b9db89d01fb343c0/flake.nix#L34-L40

Then I symlink the resulting `node_modules` folder into the node-red path

https://github.com/nix-how/ming/blob/0a91236e7c90dfdd8b306f41b9db89d01fb343c0/vm.nix#L90-L92
