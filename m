From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Thu, 09 Jan 2025 14:35:30 +0000
Message-ID: <372034.c2580403849@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2580403849
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I reckon the shared Wayland session module should say something like that:
> 
> ```nix
> {
>   xdg.portal.wlr.enable = lib.mkIf enableWlrPortal true;
> }
> ```

That's just the same as the current check and will also fail.
You have to ensure that the `false` (or rather the "don't care" scenario) has lower priority than the `true`. @xinyifly made one possible suggestion, but frankly `import` in the module system has always been an antipattern.
