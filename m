From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mypaint
Date: Fri, 03 Jan 2025 04:49:14 +0000
Message-ID: <348748.c2568689668@nixpkgs.nixlore.dev>
In-Reply-To: <348748@nixpkgs.nixlore.dev>
References: <348748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348748#issuecomment-2568689668
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahh ok, thanks perfect.


I have replaced the default "pkgs.mypaint" package with this now and it seems to work:

    (pkgs.mypaint.overrideAttrs (oldAttrs: rec {
      doInstallCheck = false; # Turn off install check
      checkPhase = null; # Disable check phase
    }))
    
 Thanks for the help!
