From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Tue, 29 Oct 2024 00:22:28 +0000
Message-ID: <341219.c2442917981@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2442917981
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `programs.gamemode.enable` and its `gamemoderun` binary (installed in `environment.systemPackages` via the option) in steam. But after this PR, steam cannot find `gamemoderun` anymore, is this expected?

I tried to set `programs.steam.extraPackages = [ pkgs.gamemode ];`. With this line set, `gamemoderun` is found by steam, but many games are unable to find OpenGL anymore, even on default command line without actually wrapping `gamemoderun`.

```
Unable to find a supported OpenGL core profile
Failed to create valid graphics context: please ensure you meet the minimum requirements
E.g. OpenGL core profile 3.2 or later for OpenGL Core renderer
No supported renderers found, exiting
```

In summary:

- Before this PR: games work, gamemoderun work.
- After this PR: games work, gamemoderun in systemPackages cannot be found by steam.
- After this PR and set `programs.steam.extraPackages = [ pkgs.gamemode ];`: gamemoderun is found, games are broken.
