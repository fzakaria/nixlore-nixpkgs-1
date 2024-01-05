From: "AlephNought0" <AlephNought0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Unable to screenshare on Wayland
Date: Fri, 05 Jan 2024 04:04:45 +0000
Message-ID: <277230.c1878092466@nixpkgs.nixlore.dev>
In-Reply-To: <277230@nixpkgs.nixlore.dev>
References: <277230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277230#issuecomment-1878092466
X-GitHub-Login: AlephNought0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue after 30th December and now I have finally fixed the issue at least for myself. If you are using hyprland flake just like me, then you most likely use ``xdg-desktop-portal-hyprland`` flake too so you have both on the latest version. 

However, if you are using ``programs.hyprland.enable = true;`` then there's the problem. It seems that this module enables the older version of ``xdg-desktop-portal-hyprland`` instead of the current one, unlike with hyprland.  That is my theory at least.

So what I have done is added this to my config ``programs.hyprland.portalPackage = inputs.xdg-desktop-portal-hyprland.packages."${pkgs.system}".xdg-desktop-portal-hyprland;`` and after rebuilding streaming started working. I believe adding the input into extraPortals should work too but it didn't for me for some reason. I might try it again but either way the streaming at least works now!

And yeah, I agree with you that the Vencord team could have been more respectful. My experience with them isn't goot either.

Edit: Adding the input to extraPortals works. I was just trying to test it right after boot and I guess the service didn't start yet. I tested it again and waited this time and I get the same results, streaming works.
