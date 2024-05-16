From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules should not set environment variables to executable names available in $PATH
Date: Thu, 16 May 2024 10:01:50 +0000
Message-ID: <311207.c2114762796@nixpkgs.nixlore.dev>
In-Reply-To: <311207@nixpkgs.nixlore.dev>
References: <311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311207#issuecomment-2114762796
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure? My experiment shows that `nix-collect-garbage` keeps all store paths referenced by environment variables.

Indeed you can check `sudo nix-store --gc --print-roots` to see which paths have an implicit GC root on them and where it comes from (i.e. a process' env, exe or maps).

Still, such stale references can cause other issues and annoyances like requiring logging out for some changes to actually apply.
