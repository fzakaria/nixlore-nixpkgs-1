From: "Zonsopkomst" <Zonsopkomst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-desktop/gdm?: Screen Lock requires GDM
Date: Wed, 11 Jun 2025 13:21:15 +0000
Message-ID: <415677.c2962691178@nixpkgs.nixlore.dev>
In-Reply-To: <415677@nixpkgs.nixlore.dev>
References: <415677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415677#issuecomment-2962691178
X-GitHub-Login: Zonsopkomst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you run the eval off of main or clan git?  The link I provided was to the clan branch.  I do need to talk to the clan devs to see what is up with the clan.directory eval warning, but they were the ones that helped setup my config, and I do not believe that has anything to do with gnome/gdm as it has been providing that error for over a year now with no negatives other than the error.

> ```
> nix eval .#nixosConfigurations.weda.config.services.displayManager.gdm.enable
> evaluation warning: It appears you set 'clan.directory = self'. Instead set 'clan.self = self'. 'clan.directory' expects a path
> evaluation warning: It appears you set 'clan.directory = self'. Instead set 'clan.self = self'. 'clan.directory' expects a path
> false
> ```

I had already changed the obsolete xserver to the new one, committed it, and rebuilt using that option.  No difference.  If I rollback to my previous, there was no issue.  Any other suggestions?  Thanks!
 
> ```
> nix eval .#nixosConfigurations.weda.config.services.xserver.displayManager.gdm.enable
> evaluation warning: It appears you set 'clan.directory = self'. Instead set 'clan.self = self'. 'clan.directory' expects a path
> evaluation warning: It appears you set 'clan.directory = self'. Instead set 'clan.self = self'. 'clan.directory' expects a path
> trace: Obsolete option `services.xserver.displayManager.gdm.enable' is used. It was renamed to `services.displayManager.gdm.enable'.
> false
> ```
