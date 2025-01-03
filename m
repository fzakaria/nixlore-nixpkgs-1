From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf-git-sh: tmux not properly added as dependency
Date: Fri, 03 Jan 2025 13:29:43 +0000
Message-ID: <368223.c2569224721@nixpkgs.nixlore.dev>
In-Reply-To: <368223@nixpkgs.nixlore.dev>
References: <368223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368223#issuecomment-2569224721
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the bug report.

I think this is an issue with the fzf derivation, as fzf-git-sh does have tmux as a dependency, and where it calls tmux directly, it works fine. The problems happens when it calls fzf-tmux (from fzf), which expects tmux to be on your path.

@Br1ght0ne @Ma27 @zowoq it looks as though updating all of the references to tmux in fzf-tmux to a full path would be difficult. Do any of you object if I raise a PR to wrap it? (i.e. with makeWrapper/wrapProgram).
