From: "aldrenean" <aldrenean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gamescope cannot be used to launch Steam games
Date: Sat, 26 Oct 2024 19:51:23 +0000
Message-ID: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516
X-GitHub-Login: aldrenean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to use gamescope with Steam games, by adding 'gamescope -- %command%' to the game's launch options, doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install steam (programs.steam.enable = true)
2. Enable gamescope with 'programs.gamescope.enable = true'
3. Also set 'programs.gamescope.capSysNice = true'
4. Add 'gamescope -- %command%' to the launch options in the game's properties 
5. Try launching the game

### Expected behavior
The game should open, running inside of a gamescope instance.

### Additional context
Logging the output with 'gamescope -- %command% >> out.txt' gives only one line of output: "failed to inherit capabilities: Operation not permitted". It sounds like a permissions issue, though setting capSysNice to true for gamescope should hypothetically let it renice itself.

[This comment](https://discourse.nixos.org/t/launching-steam-games-with-gamescope-and-mangohud/23936/18) suggests that using the flatpak version of Steam resolves this issue. I have not tested this, as it's non-trivial to transition from a native to flatpak steam installation, but regardless, the behavior with the native package should be fixed.

### Notify maintainers
@K900
@zhaofengli 
@Scrumplex 
@PedroHLC 
@nrdxp 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.5709.c0b1da36f7c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351516
