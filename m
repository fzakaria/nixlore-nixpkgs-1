From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: fix programs not found error in scripts
Date: Wed, 02 Oct 2024 13:08:19 +0000
Message-ID: <345841.c2388603202@nixpkgs.nixlore.dev>
In-Reply-To: <345841@nixpkgs.nixlore.dev>
References: <345841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345841#issuecomment-2388603202
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If your actual `PATH` variable is not being imported into your systemd user environment, then you didn't configure your session correctly.
> 
> This should really work out of the box. Since we are providing an NixOS option.

Considering that many other things also depend on certain environment variables being set in the sytemd user environment, I would argue that it is already inherently broken if you don't import your session variables. Another symptom of not properly importing your session variables into systemd is that icons are broken in Waybar's tray.

All of these problems (and probably more) will also apply to any application that is started by Waybar, as those will inherit the limited set of environment variables from the service.
