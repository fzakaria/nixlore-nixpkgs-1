From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegastrike: init at 0.8.0
Date: Tue, 30 Jul 2024 07:38:39 +0000
Message-ID: <285802.c2257680301@nixpkgs.nixlore.dev>
In-Reply-To: <285802@nixpkgs.nixlore.dev>
References: <285802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285802#issuecomment-2257680301
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- About `hydraPlatforms = [ ];`: since vegastrike-utcs-data are only assets being downloaded without any build, there is no reason to let hydra "build" it, it would just make it waste bandwidth. See also https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/0ad/data.nix
- About vegastrike-utcs-data's version: I was thinking here that it should match the engine's version. Why would you change that ?
- About nativeBuildInputs in vegastrike: nativeBuildInputs are build-time dependencies, not runtime. buildInputs are dependencies needed both at build-time and runtime.
- About licenses: I did a mistake here it seems. The assets are under GPL2 (only or later ? don't know) and the engine is gpl3Later
- About runHook style: I prefer my style :p
- About supporting Windows and macOS: the way it works, unless it changed, is that when submitting a package you only fill in the platforms which you have tested. Since I've only tested linux that's what I've put there. People who are on other platforms can later on test the package and report in to say that it works on their platforms, or improve the package to make it support the platform.
The point of that is that often packages that should work on MacOS actually need some MacOS-specific improvements and don't work right away. As for Windows, since when does Nix have Windows support ? I remember that there was no Windows support, and in https://nixos.org/download/ I only see support for WSL which is in fact linux
