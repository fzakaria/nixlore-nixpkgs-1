From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make update script shebangs independent of the current working directory
Date: Wed, 16 Jul 2025 09:37:41 +0000
Message-ID: <425551.c3077771050@nixpkgs.nixlore.dev>
In-Reply-To: <425551@nixpkgs.nixlore.dev>
References: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551#issuecomment-3077771050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `-p <list of packages> -I nixpkgs=.`

My testing shows that `lix` does not support this style at all. `nix-shell` just exits with code 1 without any message.

With the direction that https://github.com/NixOS/nixpkgs/pull/425068/commits/b68cc636d3d150925699486e3122a1d8da4e4984 is heading, aka depending on the availability of nixpkgs' development shell, maybe setting `NIX_PATH` in there is not too bad?

This would force it on everyone and you wouldn't need to write your update script in a special way. Much less error prone, I think.
