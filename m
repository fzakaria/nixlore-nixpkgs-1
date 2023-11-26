From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.2_=E2=86=92_1.10.0?=
Date: Sun, 26 Nov 2023 17:27:16 +0000
Message-ID: <270173.c1826841699@nixpkgs.nixlore.dev>
In-Reply-To: <270173@nixpkgs.nixlore.dev>
References: <270173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270173#issuecomment-1826841699
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it manually using 

```
$ nix develop .#osm2pgsq

$ phases="${prePhases[*]:-} unpackPhase patchPhase" genericBuild
$ phases="${preConfigurePhases[*]:-} configurePhase ${preBuildPhases[*]:-} buildPhase" genericBuild

```

and can confirm that `install-gen` target doesn't exist

```
make install-gen
make: *** No rule to make target 'install-gen'.  Stop.
```

I also checked the changes in source code and I couldn't find anything relevant.
