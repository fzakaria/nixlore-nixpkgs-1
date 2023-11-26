From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: save luarocks config as derivation
Date: Sun, 26 Nov 2023 02:41:26 +0000
Message-ID: <269402.c1826472505@nixpkgs.nixlore.dev>
In-Reply-To: <269402@nixpkgs.nixlore.dev>
References: <269402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269402#issuecomment-1826472505
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah

![Screenshot_20231126_041708_Element](https://github.com/NixOS/nixpkgs/assets/56650223/a5e781c9-fe5b-499f-b09a-c92a45081f3c)

If this only doubles the derivation amount then it shouldn't cause such noticeable changes .


You could optimize by getting rid of the derivations and adding a function to lua which takes a luarock package and writes the config to a file, then the people who want to see the config file often can make a shell function which takes a luarock package and does `nix build --expr`
