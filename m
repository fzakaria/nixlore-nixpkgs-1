From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-base: add git & rsync
Date: Mon, 08 Jul 2024 18:15:02 +0000
Message-ID: <325511.c2214869645@nixpkgs.nixlore.dev>
In-Reply-To: <325511@nixpkgs.nixlore.dev>
References: <325511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325511#issuecomment-2214869645
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should `gitMinimal` be used instead?
it's a third the closure size
```bash
$ nix path-info -Sh $(nix build --print-out-paths nixpkgs#git)
/nix/store/1zyjd4qmdgwrkvcvmxddrka6lzzx1h2b-git-2.44.1   316.3 MiB
$ nix path-info -Sh $(nix build --print-out-paths nixpkgs#gitMinimal)
/nix/store/vjzkh497v13asja08g41zilix8lnfsnq-git-minimal-2.44.1   114.7 MiB
```
the only downside i can see is that it doesn't include manual pages
