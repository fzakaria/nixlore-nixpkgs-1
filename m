From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Sat, 16 Nov 2024 17:10:04 +0000
Message-ID: <355563.c2480669595@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#issuecomment-2480669595
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Initially after ran archipelago i got this error:
>
> ```
> $./result/bin/archipelago        
> Traceback (most recent call last):
>   File "/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/bin/.archipelago-wrapped", line 28, in <module>
>     from worlds.LauncherComponents import Component, components, Type, SuffixIdentifier, icon_paths
>   File "/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/worlds/__init__.py", line 15, in <module>
>     user_folder = user_path("worlds") if user_path() != local_path() else user_path("custom_worlds")
>                                          ^^^^^^^^^^^
>   File "/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/Utils.py", line 183, in user_path
>     shutil.copytree(local_path(dn), user_path(dn), dirs_exist_ok=True, copy_function=copy_fn)
>   File "/nix/store/xscbbcx260v1d9libcrc472jwx210bc0-python3-3.11.10/lib/python3.11/shutil.py", line 573, in copytree
>     return _copytree(entries=entries, src=src, dst=dst, symlinks=symlinks,
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/xscbbcx260v1d9libcrc472jwx210bc0-python3-3.11.10/lib/python3.11/shutil.py", line 527, in _copytree
>     raise Error(errors)
> shutil.Error: [('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/custom/.gitignore', '/home/sebastian/Archipelago/data/sprites/custom/.gitignore', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/custom/.gitignore'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/custom/link.apsprite', '/home/sebastian/Archipelago/data/sprites/custom/link.apsprite', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/custom/link.apsprite'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/ladx/Matty_LA.bdiff', '/home/sebastian/Archipelago/data/sprites/ladx/Matty_LA.bdiff', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/ladx/Matty_LA.bdiff'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/ladx/Bowwow.bdiff', '/home/sebastian/Archipelago/data/sprites/ladx/Bowwow.bdiff', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/ladx/Bowwow.bdiff'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/ladx/Mario.bdiff', '/home/sebastian/Archipelago/data/sprites/ladx/Mario.bdiff', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/ladx/Mario.bdiff'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/ladx/Tarin.bdiff', '/home/sebastian/Archipelago/data/sprites/ladx/Tarin.bdiff', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/ladx/Tarin.bdiff'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/ladx/Richard.bdiff', '/home/sebastian/Archipelago/data/sprites/ladx/Richard.bdiff', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/ladx/Richard.bdiff'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/ladx/Bunny.bdiff', '/home/sebastian/Archipelago/data/sprites/ladx/Bunny.bdiff', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/ladx/Bunny.bdiff'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/ladx/Luigi.bdiff', '/home/sebastian/Archipelago/data/sprites/ladx/Luigi.bdiff', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/ladx/Luigi.bdiff'"), ('/nix/store/59xvp93k7i8c3dggpm8858l5a7ryv01q-archipelago-0.5.0/lib/python/archipelago/data/sprites/alttpr/.gitignore', '/home/sebastian/Archipelago/data/sprites/alttpr/.gitignore', "[Errno 13] Permission denied: '/home/sebastian/Archipelago/data/sprites/alttpr/.gitignore'")]
> ```
>
> But after removing the `/home/sebastian/Archipelago` Folder it started succesfully.
>
> One change i noticed is that it doesn't appear in my home menu anymore (Missing `archipelago.desktop` file?). But this has the "upside" that it longer breaks initial Minecraft setup which is only shown in a console (y/n for Downloading Forge, accept EULA, etc..).
>
> Also now that the Minecraft randomizer runs on `1.20.4`, i think the `archipelago-minecraft` package variant could updated to use `jdk21`.

interesting. I ran into that error because the shutil.copytree function(used to copy files into that player-specific directory) copies file permissions of the files it copies. and since they come from the nix store they are all marked read-only. That was one of the problems I wanted to solve with this(and did end up solving but it can't handle an existing read-only directory that was created before my patch). I'll look into re-adding the .desktop file, should be able to be copied out or generated(done). I'll update the JDK as well(done).

FWIW, the console-only setup steps could be run(presumably) by running `archipelago` in the terminal previously. I never tested them.

As for the other programs, I'd be glad to help write packages for them, but since I don't use or play them, I wouldn't want to be a maintainer for them.
