From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 28 Aug 2024 20:20:09 +0000
Message-ID: <331150.c2316180501@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2316180501
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if #336824 would be helpful for bisecting Avalonia.
> 
> Does dotnet have anything useful for building with source dependencies? AFAIK you'd have to do:
> 
>     * build avalonia locally to packages (.nupkg)
> 
>     * add local package source in nexusmods-app
> 
>     * do a full restore
> 
> 
> on each bisect step.
> 
> When I get some time I'll try to at least repro the crash with source-built avalonia.

I was able to reproduce the issue using buildDotnetModule with default avalonia.app template. Changing Avalonia packages version from 11.0.0 (working) to 11.1.0 (non-working). So I guess bisecting Avalonia could be done directly inside their git repo using simple test project.
