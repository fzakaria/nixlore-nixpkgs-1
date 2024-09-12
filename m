From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 16:16:38 +0000
Message-ID: <331150.c2346723750@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2346723750
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the .desktop entry that's being created is pointing to an unwrapped dotnet app.
In my case, this entry points to a path `/nix/store/w0xgba2xgipw1i3hppp8ndbrw5vv0z00-nexusmods-app-0.6.0/lib/nexusmods-app/NexusMods.App` .
When I checked logs with `journalctl -r` there is an error about missing dotnet runtime:
```
You must install .NET to run this application.

App: /nix/store/w0xgba2xgipw1i3hppp8ndbrw5vv0z00-nexusmods-app-0.6.0/lib/nexusmods-app/NexusMods.App
Architecture: x64
App host version: 8.0.8
.NET location: Not found

Learn more:
https://aka.ms/dotnet/app-launch-failed

Download the .NET runtime:
https://aka.ms/dotnet-core-applaunch?missing_runtime=true&arch=x64&rid=linux-x64&os=nixos.24.11&apphost_version=8.0.8

```

During bisect steps I also glanced over nexusmods-app source code and noticed that it has built-in .desktop generation functionality, that runs on app startup automatically. So it may be the case that correct desktop entry from build time is overridden with incorrect one during startup.
