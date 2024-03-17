From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-kde: 0.2.4 -> 0.2.6
Date: Sun, 17 Mar 2024 19:30:57 +0000
Message-ID: <296564.c2002589745@nixpkgs.nixlore.dev>
In-Reply-To: <296564@nixpkgs.nixlore.dev>
References: <296564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296564#issuecomment-2002589745
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it stands at the moment for either PR (This and #294507), it might be better to wait on the outcome of https://github.com/catppuccin/kde/issues/56
> 
> 
> 
> Both PRs are available for users to use and build themselves temporarily if necessary.
> 
> 
> 
> We can end up with a really clean solution in the "master" catpuccin theme depending on the resolution of the upstream issue above

Yeah. Best case scenario, catppuccin/kde#56 gets fixed, no patches or stubs necessary, everyone happy with a very clean deriv. 

However, it looks like the upstream maintainer is taking a while to get to it, and honestly I think I'd rather let this PR go forward as a stop-gap measure: 
- If catppuccin/kde#56 is fixed without any substantial changes, then we could just update the source and remove the patch without any version changes as an internal refactor, providing the end results are the same;
- This PR builds onto the existing deriv while #294507 pretty much rewrote half of it with some... dubious choices. (I'm not exactly happy with the fact that PR changes the deriv to only output one specific combination of flavor/accent/decoration style, for example) The approach taken there will take more discussion to hammer out, which means even more delays to the end users;
- Finally, this PR seems to have more momentum due to its simplicity. The creator of the other PR hasn't responded to any of my review comments, which is honestly a bit worrisome

In the end, having the theme available and working for Plasma 6 users should be a priority, given how many people have already switched. If we wait longer for the more substantial PR or for upstream to modify the script, we might cause a lot of people to wait for us to update before they update to Plasma 6, or even to choose an entirely different theme altogether. Therefore, we should try to get this in Nixpkgs fairly quickly
