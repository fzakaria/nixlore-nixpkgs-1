From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gettext: adopt and update
Date: Sat, 30 Mar 2024 06:32:45 +0000
Message-ID: <299647.c2027941508@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647#issuecomment-2027941508
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil apologies in advance.

I am collecting some work on updates at gettext.
One of the restrictions of this new by-name hierarchy is that the package is self-contained.

However, this expression requires a file from `build-support/setup-hooks/`, namely `role.bash`

The easy and dirty solution is make a copy of this file.

I am thinking about creating a Nix package that installs all these `build-support/setup-hooks/` in the Nix Store so that it can be retrieved  by Nix expressions like `${nix-setup-hooks}/share/setup-hooks/role.bash`.
What do you think?
