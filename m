From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app-unfree: 0.4.1 -> 0.5.3
Date: Thu, 25 Jul 2024 23:43:25 +0000
Message-ID: <329592.c2251578915@nixpkgs.nixlore.dev>
In-Reply-To: <329592@nixpkgs.nixlore.dev>
References: <329592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329592#issuecomment-2251578915
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine, but attempting to run the app results in:

```
Unhandled exception. System.IO.FileNotFoundException: Could not load file or assembly 'Microsoft.Extensions.DependencyInjection, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'. The system cannot find the file specified.

File name: 'Microsoft.Extensions.DependencyInjection, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'
   at Microsoft.Extensions.Hosting.HostBuilder..ctor()
   at NexusMods.App.Program.BuildSettingsHost() in /build/source/src/NexusMods.App/Program.cs:line 180
   at NexusMods.App.Program.Main(String[] args) in /build/source/src/NexusMods.App/Program.cs:line 42
fish: Job 1, './result/bin/NexusMods.App' terminated by signal SIGABRT (Abort)
```

In addition to that, we will need to incorporate other changes, such as those in #318647
