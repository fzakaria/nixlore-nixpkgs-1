From: "jessie-ross" <jessie-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: fix fish db does not exist error
Date: Fri, 13 Jun 2025 10:21:22 +0000
Message-ID: <408910.c2969867094@nixpkgs.nixlore.dev>
In-Reply-To: <408910@nixpkgs.nixlore.dev>
References: <408910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408910#issuecomment-2969867094
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this happens is because `fish` source itself searches for and uses `command-not-found` automatically:
https://github.com/fish-shell/fish-shell/blob/d584f36f5d68cc623d3b4fa685d0cb250fe68552/share/functions/fish_command_not_found.fish#L42-L46

While in zsh and bash this needs to be explicitly enabled, and we add prefacing scripting to check for the existence of the database.

Furthermore, the database generally won't exist if a system has been setup using flakes, as this tool relies on nix-channels for the database, so perhaps we should disable this tool by default - new users won't know about this tool if they use flakes and any other shell, which I believe is the general case.

Otherwise, we could move the database check within the perl shell script and simplify this module.
