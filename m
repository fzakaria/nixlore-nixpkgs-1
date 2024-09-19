From: "ldesousa" <ldesousa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGis fails to start with an exception
Date: Thu, 19 Sep 2024 07:51:00 +0000
Message-ID: <341351.c2360244961@nixpkgs.nixlore.dev>
In-Reply-To: <341351@nixpkgs.nixlore.dev>
References: <341351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341351#issuecomment-2360244961
X-GitHub-Login: ldesousa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try to remove `~/local/share/nix/trusted-settings.json` file and run nix command again.
> 
> Also, you can try to use `--accept-flake-config` flag.

I just tried both things, but Nix still goes into compilations (see below). Is there any way to limit the number of cores and the RAM the compiler uses?

```
$ rm ./.local/share/nix/trusted-settings.json
$ nix profile install github:imincik/my-geospatial-nix-flake#qgis --accept-flake-config
warning: ignoring untrusted substituter 'https://geonix.cachix.org', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
warning: ignoring the client-specified setting 'trusted-public-keys', because it is a restricted setting and you are not a trusted user
[2/0/3 built] building qgis-unwrapped-3.38.2 (buildPhase): [592/9784] Building CXX object src/providers/pdal/CMakeFiles/pdal_wrench.dir/__/__/__/external/pda
```
