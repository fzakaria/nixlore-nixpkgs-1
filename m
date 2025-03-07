From: "Zerodya" <Zerodya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure. Getting error "The top-level plasma-workspace alias has been removed." but I can't trace back the reason
Date: Fri, 07 Mar 2025 17:50:55 +0000
Message-ID: <387306.c2707057063@nixpkgs.nixlore.dev>
In-Reply-To: <387306@nixpkgs.nixlore.dev>
References: <387306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387306#issuecomment-2707057063
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried that, but didn't find much. What I did was something far more trivial which was just doing a `grep $USER` on the trace log to find the affected file in my config (duh).

Turns out the issue comes from the home-manager service `xembed-sni-proxy`, because its default package option is `plasma-workspace` which is no longer available and should be replaced with `kdePackages.plasma-workspace` instead.

Opened an issue there: https://github.com/nix-community/home-manager/issues/6580
