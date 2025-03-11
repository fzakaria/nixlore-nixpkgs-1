From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 19:38:14 +0000
Message-ID: <387294.c2715504990@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2715504990
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be very helpful to me/others if you included some extra lines before the actual failure so that we can see which build task is failing. (I assume it's still the same place as the other failures)
> > In any case, I'll try tracking down the issue. I'll get back to you if I found anything.
> 
> Sorry, but I was already trying to rebuild it before reading this message, and I managed to build it successfully just by forcing this line:
> 
> ```diff
> -node_module_version = info.modules;
> +node_module_version = lib.toInt info.modules;
> ```
> 
> [Line 185 of common.nix](https://github.com/NixOS/nixpkgs/blob/fb25d7111b7d2937554220aab478e39e7a1e93c7/pkgs/development/tools/electron/common.nix#L185)
> 
> Of course, my fix is not ideal—I just needed it to build Electron as quickly as possible—but it might help in identifying the issue.

I assume this might break electron versions below 35. Should we conditionalize?
