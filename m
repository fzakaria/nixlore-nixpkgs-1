From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Fri, 11 Oct 2024 09:07:26 +0000
Message-ID: <347605.c2406973307@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#issuecomment-2406973307
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, to address this concern, I can probably add an option to prevent Flatpak's automatic updates, giving users more control and potentially reducing unexpected issues.
> 
> In case you haven't seen them, I'd suggest looking at [nix-flatpak](https://github.com/gmodena/nix-flatpak) and [declarative-flatpak](https://github.com/GermanBread/declarative-flatpak) for some inspiration here. Here's an idealized version of what I think the flatpak module should be:
> 
> ```nix
> {
>   services.flatpak = {
>     enable = true;
>     installLocation = "/var/lib/flatpak";
>     overrides = {
>       global = {
>         environment = {
>           "GTK_THEME" = "Breeze-Dark";
>         };
>       };
>       "org.mozilla.firefox" = {
>         environment = {
>           "MOZ_ENABLE_WAYLAND" = "1";
>         };
>         filesystems = [
>           "!home"
>           "/home/user/Pictures"
>           "/mnt/Downloads"
>         ];
>         sockets = [
>           "!x11"
>         ];
>       };
>     };
>     packages = [
>       {
>         name = "org.mozilla.firefox";
>         commit = "latest"; # default, or put in flatpak hash, see: https://docs.flatpak.org/en/latest/tips-and-tricks.html
>         origin = "flathub"; # default
>       }
>       "org.mozilla.Thunderbird"
>     ];
>     remotes = [
>       {
>         name = "flathub";
>         location = "https://flathub.org/repo/flathub.flatpakrepo";
>       }
>       {
>         name = "flathub-beta";
>         location = "https://flathub.org/beta-repo/flathub-beta.flatpakrepo";
>       }
>     ];
>     removeUnmanagedPackages = true;
>     update = {
>       auto.update = true;
>       auto.onCalendar = "weekly";
>     };
>   };
> }
> ```

Thank you for the information and suggestions! I'll look into the two repositories that you mentioned and I'll try to implement the update part first (maybe the remote part as well?). I might open another PR for the rest after this one get merged since the main goal of this PR is NixOS-integrated Flatpak package management and it will also be a bit chaotic if I do everything here.
