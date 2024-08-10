From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild list-generations` fails with exit code 141
Date: Sat, 10 Aug 2024 20:53:18 +0000
Message-ID: <333734.c2282275062@nixpkgs.nixlore.dev>
In-Reply-To: <333734@nixpkgs.nixlore.dev>
References: <333734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333734#issuecomment-2282275062
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

welp 1 minute off, I also submitted a PR haha. Well my reasoning was that `${PAGER:cat}` is just invalid syntax, per https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html. `cat` would act as an offset here, which doesn't make sense. And I guess `bash` is interpreting that "offset" as `0` (`zsh` on the other hand throws an error).
