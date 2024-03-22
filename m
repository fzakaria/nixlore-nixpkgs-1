From: "mjjs" <mjjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire not applying extra config after upgrade
Date: Fri, 22 Mar 2024 21:26:01 +0000
Message-ID: <298158.c2015953338@nixpkgs.nixlore.dev>
In-Reply-To: <298158@nixpkgs.nixlore.dev>
References: <298158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298158#issuecomment-2015953338
X-GitHub-Login: mjjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the easier way is probably not trying to nixify the pipewire-json:
>
> ```nix
> services.pipewire.configPackages = [
>   (pkgs.writeTextDir "share/pipewire/foo/bar.conf" ''
>     -- contents here
>   '')
> ];
> ```
>
> so you can keep it as a string

Thanks a lot. I tried creating the pipewire config the way you described, rebooted, and now it works as before. From my POV, this can be closed, but I'm not sure if that's desired as this looks like a regression.
