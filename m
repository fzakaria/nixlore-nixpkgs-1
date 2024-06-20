From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 17:08:20 +0000
Message-ID: <318647.c2181162528@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181162528
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER thanks for your input! Do you have any thoughts on the runtime error we're all getting:
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-318647-3/results/nexusmods-app/bin]$ ./NexusMods.App 
> Unhandled exception. System.IO.FileNotFoundException: Could not load file or assembly 'Microsoft.Extensions.DependencyInjection, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'. The system cannot find the file specified.
> 
> File name: 'Microsoft.Extensions.DependencyInjection, Version=8.0.0.0, Culture=neutral, PublicKeyToken=adb9793829ddae60'
>    at Microsoft.Extensions.Hosting.HostBuilder..ctor()
>    at NexusMods.App.Program.BuildSettingsHost() in /build/source/src/NexusMods.App/Program.cs:line 171
>    at NexusMods.App.Program.Main(String[] args) in /build/source/src/NexusMods.App/Program.cs:line 39
> Aborted (core dumped)
> ```
> 
> ?

@MattSturgeon this seems to be because it is not finding its dependencies, maybe because of the single file or self-contained deployment, I'd try disabling those and see if it works.

I'll run some tests locally and see if I can get it to build
