From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 1.5.06 -> 1.6.00
Date: Sun, 26 May 2024 23:45:47 +0000
Message-ID: <308442.c2132436553@nixpkgs.nixlore.dev>
In-Reply-To: <308442@nixpkgs.nixlore.dev>
References: <308442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308442#issuecomment-2132436553
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had not dug further as I am not really familiar with the plugin structure.

... my plug path is slightly longer:
```
echo $QT_PLUGIN_PATH | wc -c
9940
```

... apparently mentioning all kinds of plugsins from KDE applications. An except:
```
/nix/store/j7akn95sdg5dm2166fzc08dysqf6yqqx-konsole-23.08.5/lib/qt-5.15.12/plugins:/nix/store/j8cr4kyhj9v5p2dl2djz7fla1wvz19yi-qtmultimedia-5.15.12-bin/lib/qt-5.15.12/plugins:/nix/store/hqkqjardabcvlk6gwrkk5dxf9ixgxjbk-knewstuff-5.115.0-bin/lib/qt-5.15.12/plugins:/nix/store/6f7mydl6pgjklw00d1x6sid8s05b7hc8-kio-5.115.0/lib/qt-5.15.12/plugins:/nix/store/7gf63pcfli853ah9ywjyq9ncvlybn1vw-phonon-4.11.1/lib/qt-5.15.12/plugins:/nix/store/3r6i9g4hg7dh8zgwrng2pmbpgvxqfq5z-kxmlgui-5.115.0-bin/lib/qt-5.15.12/plugins:/nix/store/2pdv4rm71fwfkclnvy7cd1xk5njpc5qw-ktextwidgets-5.115.0-bin/lib/qt-5.15.12/plugins: 
... and so on
```

So I suspect if any in that path interferes with whatever lightburn is bundled with, then this might be the problem.
