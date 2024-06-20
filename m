From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 09:43:06 +0000
Message-ID: <318647.c2180258070@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2180258070
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > upgrade is blocked by #320204 [not being in nixos-unstable](https://nixpk.gs/pr-tracker.html?pr=320204) yet.
> 
> Why is that a blocker, considering this PR is targeting master (not unstable)?

It's a blocker for my local system, not for this branch. But I was able to work around it with [this patch](https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2137120500), so I'm just building the latest version to see if I can upload a new one.

Update: Builds on my system, but the executable is still broken:

```
❯ ./result/bin/NexusMods.App 
Unhandled exception. System.IO.FileNotFoundException: Could not load file or assembly 'Microsoft.Extensions.DependencyInjection, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'. The system cannot find the file specified.

File name: 'Microsoft.Extensions.DependencyInjection, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'
   at Microsoft.Extensions.Hosting.HostBuilder..ctor()
   at NexusMods.App.Program.BuildSettingsHost() in /build/source/src/NexusMods.App/Program.cs:line 180
   at NexusMods.App.Program.Main(String[] args) in /build/source/src/NexusMods.App/Program.cs:line 42
Aborted (core dumped)
```

It's still in the dependencies:

```
❯ grep '"Microsoft.Extensions.DependencyInjection"' pkgs/by-name/ne/nexusmods-app/deps.nix 
  (fetchNuGet { pname = "Microsoft.Extensions.DependencyInjection"; version = "8.0.0"; sha256 = "0i7qziz0iqmbk8zzln7kx9vd0lbx1x3va0yi3j1bgkjir13h78ps"; })
```

Still no idea at all what's causing this.
