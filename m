From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singular, gfan: fix the same clang-19 error
Date: Thu, 02 Jan 2025 10:40:31 +0000
Message-ID: <370174.rc1900743932@nixpkgs.nixlore.dev>
In-Reply-To: <370174.rc1900738287@nixpkgs.nixlore.dev>
References: <370174@nixpkgs.nixlore.dev> <370174.rc1900738287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370174#discussion_r1900743932
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/singular/package.nix b/pkgs/by-name/si/singular/package.nix
> @@ -173,6 +183,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    enableParallelBuilding = true;
> +  __darwinAllowLocalNetworking = true;

not leftover -- fixes the doc build:

```
   ? ERROR on binding (no free port available?)
   ? error occurred in or before tasks.lib::startTasks_child line 456: `    int port = system("reserve", 1);`
   ? expected int-expression. type 'help int;'
   ? leaving tasks.lib::startTasks_child (0)
   ? error in eval
```
