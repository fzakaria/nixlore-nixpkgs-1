From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Waveterm: init at v0.7.6
Date: Mon, 29 Jul 2024 07:20:19 +0000
Message-ID: <330792.c2255139812@nixpkgs.nixlore.dev>
In-Reply-To: <330792@nixpkgs.nixlore.dev>
References: <330792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330792#issuecomment-2255139812
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are also updating `notesnook`, this should also be reflected in the title of the PR.

CI complains about the formatting not being respected. You can enter the nix-shell provided by nixpkgs and use `nixfmt` to properly format your files. 

Adding yourself as the maintainer of this package won't work since you are not listed in the `maintainer-list.nix` file, you should add yourself to the list (in it's own separate commit).

Also, you should only have commits for the relevant changes being made, in this PR case you should have 3 commits: `waveterm: init at v0.7.6`, `notesnook: 3.0.8 -> 3.0.13` and lastly `maintainers: add Marin-Kitagawa`.

Edit: Waveterm won't be built as you used `pkgs/applications` without adding it to `all-packages.nix`. You should instead use `pkgs/by-name` which doesn't need any modification of `all-packages.nix`.
