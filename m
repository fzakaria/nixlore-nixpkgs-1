From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmw: custom build of OpenSceneGraph is missing `osgdb_dae.so`
Date: Tue, 23 Jul 2024 18:44:52 +0000
Message-ID: <326874.c2245984331@nixpkgs.nixlore.dev>
In-Reply-To: <326874@nixpkgs.nixlore.dev>
References: <326874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326874#issuecomment-2245984331
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse 

Yes, of course.

1. Download [this](https://gitlab.com/OpenMW/example-suite/-/archive/master/example-suite-master.zip?path=the_hub/data) and [this](https://gitlab.com/OpenMW/example-suite/-/archive/master/example-suite-master.zip?path=game_template/data)
2. Move the contents of each of their `data/` directories to `~/.local/share/openmw/data`
3. Replace the contents of `~/.config/openmw/openmw.cfg` with this

```ini
content=template.omwgame
content=the_hub.omwaddon
```
4. Run `openmw` (not the launcher)

You should get an error that says:

```
Error loading meshes/marker_error.dae: no readerwriter for 'dae' found
```

This will actually be an even bigger issue in 0.49, because OpenMW won't even launch without the DAE loader, as they added a check upstream.
