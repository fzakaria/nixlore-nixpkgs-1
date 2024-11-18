From: "nayrsirhc" <nayrsirhc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to find /usr/share/libdrm/amdgpu.ids
Date: Mon, 18 Nov 2024 06:37:33 +0000
Message-ID: <353227.c2482076761@nixpkgs.nixlore.dev>
In-Reply-To: <353227@nixpkgs.nixlore.dev>
References: <353227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353227#issuecomment-2482076761
X-GitHub-Login: nayrsirhc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your fix does indeed remove this error
```bash
# Nixpkgs plex as example
nix build nixpkgs#plex-desktop --impure
result/bin/plex-desktop
/usr/share/libdrm/amdgpu.ids: No such file or directory
Error: Unable to set up server: sqlite3_statement_backend::loadOne: attempt to write a readonly database (N4soci10soci_errorE)

# Fixed version


nix build github:detroyejr/nixpkgs/plex-libdrm-fix#plex-desktop --impure
result/bin/plex-desktop
Error: Unable to set up server: sqlite3_statement_backend::loadOne: attempt to write a readonly database (N4soci10soci_errorE)
```

I am however left with this error afterwards sadly
`Error: Unable to set up server: sqlite3_statement_backend::loadOne: attempt to write a readonly database (N4soci10soci_errorE)`

Which seems has some relation to the sqlllite dbs  here which do all seem to have read only permissions
```bash
ls ~/.local/share/plex/Plex\ Media\ Server/Plug-in\ Support/Databases/ -l
.r--r--r-- crispy users 311K Mon Nov 18 08:19:50 2024  com.plexapp.plugins.library.db
.r--r--r-- crispy users  32K Mon Nov 18 08:19:50 2024  com.plexapp.plugins.library.db-shm
.r--r--r-- crispy users   0B Mon Nov 18 08:19:50 2024  com.plexapp.plugins.library.db-wal
```

Ran this 
```bash
chmod a+w ~/.local/share/plex/Plex\ Media\ Server/Plug-in\ Support/Databases/*
```

Waiting for it to start up at the moment but I think this last part is unrelated to what you are trying to fix here, so I can confirm your fix does work and fixes the issue described
