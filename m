From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Fri, 29 Mar 2024 20:24:21 +0000
Message-ID: <286822.c2027702749@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-2027702749
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems that buildLuarockPackage puts files in /share/lua/5.1, even withing luajitPackages.  luajit doesn't check there by default, nix used to patch it to, but we just removed that behavior.

we need to either reinstitute that, or change where files are installed (the latter feels more in line with how other lua*Packages work, but would at the very least need a changelog entry)
