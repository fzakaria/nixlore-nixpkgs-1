From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.74.1 -> 0.74.2
Date: Tue, 18 Mar 2025 21:31:14 +0000
Message-ID: <388683.c2734781348@nixpkgs.nixlore.dev>
In-Reply-To: <388683@nixpkgs.nixlore.dev>
References: <388683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388683#issuecomment-2734781348
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm using portfolio with wayland under sway without experiencing flickering issues. I tested your overlay approach, and it successfully launches portfolio in an XWayland window.
> 
> Hey, thank you very much for the fast response. I am not sure what I am doing wrong at this point. To me, it seems like nothing happens with the overlay, maybe something about our configs being different?(home-manager + flakes?) I am putting the overlay inside home modules

As you are using [useGlobalPkgs](https://github.com/Raagh/dotfiles/blob/edd83f4c3c80bab893f31a14abbcfcc78e958af1/personal/flake.nix#L44) you might want to apply the overlay on system level. If i understood it correctly then HM uses the systems nixpkgs, so i suspect that the overlay is not applied when defining in hm scope.

edit: found a quite similar ref issue on hm https://github.com/nix-community/home-manager/issues/6079 and it sounds like that its expected (like i guessed before), tho i am wondering why the assert is not triggered for you. But that might be an issue we should not discuss here, as its kinda offtopic for the portfolio pr.

edit2: so the assert is not triggert as it was reverted, as being treated as breaking change  and since here it should be at least a warning https://github.com/nix-community/home-manager/pull/6466 (should become an assert after 25.05 again)
