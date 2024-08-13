From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.rustaceanvim due to Lua module dependency dkjson hash mismatch.
Date: Tue, 13 Aug 2024 14:42:07 +0000
Message-ID: <334393.c2286431813@nixpkgs.nixlore.dev>
In-Reply-To: <334393@nixpkgs.nixlore.dev>
References: <334393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334393#issuecomment-2286431813
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few suggestions to make the issue clearer: 
1. the title, I understand that you are trying to build rustacenvim, but the issue is with a dependency (namely: dkjson) so much so, that for me it broke building luacheck. So changing the issue's title may be pertinent to convey a clear image of the issue...
2. are you on 24.11 really? I am on unstable and having that issue... so perhaps you are using flakes and `[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"` doesn't really capture that, so say it in the issue for it to be clearer. 
3. I don't think your steps to reproduce are correct... perhaps something like:
   1. change to unstable channel 
   2. run `nix build nixpkgs#brokenPackage` ?
