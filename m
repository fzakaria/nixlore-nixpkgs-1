From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 20:22:31 +0000
Message-ID: <319325.c2168711945@nixpkgs.nixlore.dev>
In-Reply-To: <319325@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#issuecomment-2168711945
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an exemple in mind where there would be *breakage* ?  the API doesn't change soi I have trouble envisioning one,the hook should do nothing if file/folder doesn't work. Anyway nixos-unstable doesn't need to work with 24.05 code.


So, if they built their own nvim in a flake, and updated their main config and not the flake, because the Lua you get the utils from is the one passed in via neovim-unwrapped they could hit an issue. This sounds rare except, this would happen for everyone who had pinned their version of the nightly overlay and then update their nixpkgs for everything else, causing their wrapNeovim function to update but be pulling the old version of lua that the flake pulled, which would cause the build to fail.

However if you got luajit from callPackage instead of neovim-unwrapped it would avoid this issue (but as you said it would cause other issues), as would adding the which check for existence of the function, so only one of the changes I suggested are needed to avoid that case.

```bash
# based on your replies, this would be all that was needed to avoid that case
# because, as you point out, the utils file was there before

echo "Looking for lua dependencies..."
source ${lua}/nix-support/utils.sh
if [ which _addToLuaPath ]; then
    # New Way
else
    # old way
    makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr}
fi
```
