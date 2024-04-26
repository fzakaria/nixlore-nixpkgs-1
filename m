From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 26 Apr 2024 20:12:51 +0000
Message-ID: <270372.r2025796631@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#pullrequestreview-2025796631
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've built and run the app. I don't have any games to test it with on this machine, but logging in seems to work ok.

The nxm handler desktop entry appears to be correct now:

```
[Desktop Entry]
Name=NexusMods.App NXM Handler
Terminal=false
Type=Application
Path=/nix/store/47cq3fxvi7zqqd7kkc0mxc0s0z7hwy8m-nexus-mods-app-0.4.1/bin
Exec=/nix/store/47cq3fxvi7zqqd7kkc0mxc0s0z7hwy8m-nexus-mods-app-0.4.1/bin/NexusMods.App protocol-invoke --url %u
MimeType=x-scheme-handler/nxm
NoDisplay=true
```

One issue with the file being created at runtime, is that when it is run via `nix run` or a shell, the desktop entry is still installed to `~/.local/share/applications`. I don't know if that is expected for nix packages?

Also, would it make sense to have an `-unfree` variant in nixpkgs with rar support? Otherwise users would have to overlay the package to enable this.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
