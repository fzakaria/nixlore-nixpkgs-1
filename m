From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 4.2.0 -> 4.2.3
Date: Wed, 07 May 2025 20:49:54 +0000
Message-ID: <398742.r2823177102@nixpkgs.nixlore.dev>
In-Reply-To: <398742@nixpkgs.nixlore.dev>
References: <398742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398742#pullrequestreview-2823177102
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

alright, there are some bones i have to pick with this PR.
1. please separate your changes to code-cursor from this pr.
2. please run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` and post the result of report.md here.

Also unrelated to this, could you refactor the
```
meta = with lib; {
    description = "Apple Filing Protocol Server";
    homepage = "https://netatalk.io/";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
    maintainers = with maintainers; [ jcumming ];
  };
```
block to not work with `with lib; as seen in #208242? It's bad practice and bad for performance when 2 with clauses are used within each other.

But save for the points i made above, this is a LGTM from me
