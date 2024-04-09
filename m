From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zim crashing on start-up
Date: Tue, 09 Apr 2024 12:32:45 +0000
Message-ID: <286950.c2045079271@nixpkgs.nixlore.dev>
In-Reply-To: <286950@nixpkgs.nixlore.dev>
References: <286950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286950#issuecomment-2045079271
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this (or at least, work around it) by setting a default cursor theme. In my case, I simply added the following package to the list of user packages (i.e. `users.users.<username>.packages`):
```nix
         (pkgs.runCommandLocal "gtk-cursor-fix" {} ''
            dir=$out/share/icons
            mkdir -p $dir
            ln -s ${pkgs.gnome.adwaita-icon-theme}/share/icons/Adwaita $dir/default
         '')
```
The above code was a minor adaptation (to use a different theme) of the code in this comment: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1762695954
