From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 16:16:27 +0000
Message-ID: <331150.c2332144931@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332144931
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying to wrap my head around that msbuild shenanigans from https://github.com/AvaloniaUI/Avalonia/pull/13840 and couple attempts to add some logging into these targets, I made a wild guess and just removed --no-build flag from [dotnet publish command](https://github.com/NixOS/nixpkgs/blob/0400761fcc25c4cc9755d45aa5e67163b5b09aae/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh#L58) . And it worked! So, it looks like that CompileAvaloniaXaml is triggered on build only, and that it puts dll someplace where dotnet publish it not able to find/copy it. I guess we need to open an issue in Avalonia repo and ask guys for help/clarification on how to deal with that.
