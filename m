From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: add missing dependencies
Date: Tue, 16 Apr 2024 08:54:17 +0000
Message-ID: <304223.c2058580237@nixpkgs.nixlore.dev>
In-Reply-To: <304223@nixpkgs.nixlore.dev>
References: <304223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304223#issuecomment-2058580237
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't these missing dependencies related to `plugins/clion-radler/DotFiles/linux-x64/dotnet` ? There was a similar problem in rider, with workaround among these lines:
> 
> ```shell
> for dir in lib/ReSharperHost/linux-*; do
>     rm -rf $dir/dotnet
>     ln -s ${dotnet-sdk_7} $dir/dotnet
> done
> ```
> 
> Isn't it better to just replace stuff completely, like
> 
> ```shell
> rm -rf plugins/clion-radler/DotFiles/linux-x64/dotnet
> ln -s ${dotnet-sdk_8} plugins/clion-radler/DotFiles/linux-x64/dotnet
> ```

The missing dependencies are due to other libraries. The .NET substitution is still required for runtime functionality, though - see #304266.
