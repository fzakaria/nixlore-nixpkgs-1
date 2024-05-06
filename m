From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `libdevil` on `x86_64-darwin`
Date: Mon, 06 May 2024 18:41:02 +0000
Message-ID: <309078.c2096676321@nixpkgs.nixlore.dev>
In-Reply-To: <309078@nixpkgs.nixlore.dev>
References: <309078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309078#issuecomment-2096676321
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on linux but I do see libdevil in the buildtime closure of jellyfin:
```
$ nix why-depends /nix/store/3wwki9m8nvcj4afxjqii5zm8gyfd4r47-jellyfin-10.8.13.drv /nix/store/idg2395nyyg30dn0l35g7dk312hx20mk-libdevil-1.7.8.drv        
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/3wwki9m8nvcj4afxjqii5zm8gyfd4r47-jellyfin-10.8.13.drv^*'
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/idg2395nyyg30dn0l35g7dk312hx20mk-libdevil-1.7.8.drv^*'
/nix/store/3wwki9m8nvcj4afxjqii5zm8gyfd4r47-jellyfin-10.8.13.drv
└───/nix/store/70kaa0nz0ivlhpz058ajiisg2ds1qiqi-jellyfin-ffmpeg-6.0.1-6.drv
    └───/nix/store/10mswrr1r07vb644f28bjl0c0z8xxyk6-avisynthplus-3.7.3.drv
        └───/nix/store/idg2395nyyg30dn0l35g7dk312hx20mk-libdevil-1.7.8.drv
```
