From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Sun, 16 Jun 2024 13:11:06 +0000
Message-ID: <320127.c2171583188@nixpkgs.nixlore.dev>
In-Reply-To: <320127@nixpkgs.nixlore.dev>
References: <320127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320127#issuecomment-2171583188
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would I go about fixing the regression?

It's not technically your fault, node2nix is not only adding your package to `node-packages.nix`, but also bumping all of them.

Instead of fixing it, try to avoid it by doing a clean commit:
1. hard-reset your branch to master
2. without any modification, run `generate-node-packages.sh`
3. commit the changes (let's call this commit "elm-node bump")
4. add the package; re-run `generate-node-packages.sh`
5. commit as "elmPackages.elm-i18next-gen: init at 1.1.0"
6. `git rebase -i master`, change the "elm-node bump" from "`pick`" to "`drop`", `:wq`
7. solve the conflicts manually (gonna pray that there is none to help you)
8. `git add -u && git rebase --continue && git push --force`
