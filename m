From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Terasology
Date: Sat, 06 Jan 2024 10:22:36 +0000
Message-ID: <279006.c1879629587@nixpkgs.nixlore.dev>
In-Reply-To: <279006@nixpkgs.nixlore.dev>
References: <279006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279006#issuecomment-1879629587
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There experienced some difficulties when trying to package this:
- it uses gradle
  - generally annoying to work with inside Nixpkgs
- custom module distro system using custom `groovyw`
  - it [fetches](https://github.com/MovingBlocks/Terasology/blob/develop/config/groovy/util.groovy) "distro" (collection of modules) information from https://github.com/Terasology/Index/tree/master/distros
  - could be solved by implementing these distros in nix

I can't currently do the gradle magic required for this to work, but wanted to leave this here for anyone trying
