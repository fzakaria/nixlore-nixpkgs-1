From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 16:58:11 +0000
Message-ID: <397133.c2787105100@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133#issuecomment-2787105100
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Instead of shutting the build servers down after the build, couldn't we just simply prevent them from starting up in the first place by passing [`--disable-build-servers` to `dotnet build`](https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-build#:~:text=in%20your%20project.-,%2D%2Ddisable%2Dbuild%2Dservers,-Forces%20the%20command) or setting [`DOTNET_CLI_USE_MSBUILD_SERVER=false`](https://learn.microsoft.com/en-us/visualstudio/msbuild/msbuild-server?view=vs-2022#shut-down-or-disable-msbuild-server)?

This would avoid the side effect you've mentioned:
> In a development shell, this may shut down the build server running for the user
