From: "mailbun" <mailbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_minetest_5.7.0_=E2=86=92_5.8.0?=
Date: Sat, 09 Dec 2023 22:18:16 +0000
Message-ID: <273207.c1848742601@nixpkgs.nixlore.dev>
In-Reply-To: <273207@nixpkgs.nixlore.dev>
References: <273207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273207#issuecomment-1848742601
X-GitHub-Login: mailbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to build that version and current dev version using overrides, but they seemingly moved input library irrlicht (their engine) uses to libXi (xinput2), that is also the same one that is needed for mobile controls, so it either throws errors that it needs libXi or builds in touchscreen mode if I override dependencies to include libXi package.

My educated guess is that it needs changes in postPatch of [irrlichtmt](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/irrlichtmt) dependency while also changing dependencies of both minetest and irrlichtmt to always include libXi
