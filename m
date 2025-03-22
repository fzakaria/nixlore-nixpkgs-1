From: "rouzwelt" <rouzwelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Sat, 22 Mar 2025 21:26:17 +0000
Message-ID: <355486.c2745800396@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2745800396
X-GitHub-Login: rouzwelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an additional note, the current setup inside devshells (`nix develop ...`) still prevents the execution of certain stubbed tools provided by Xcode, such as `lldb`.
> 
> $ command -v xcrun
> /nix/store/3bmh81r1bxb168bb273pa964x4nxv4nr-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin/xcrun
>  $ xcrun --find lldb
> error: tool 'lldb' not found
>  $ command -v lldb
> /usr/bin/lldb
>  $ lldb
> error: tool 'lldb' not found
> Outside of the shell, `lldb` works as expected:
> 
> $ xcrun --find lldb
> /Applications/Xcode.app/Contents/Developer/usr/bin/lldb
>  $ lldb
> (lldb)
> Cross-referencing:
> 

yea I exactly have the same problem with `SetFile` and none of the suggestions above helped so far, need to mention that Im using nixpkgs `master` branch at current moment in time (March 2025) btw.

anyone got any idea how to tackle this?
