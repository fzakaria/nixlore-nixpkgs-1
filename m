From: "lcscosta" <lcscosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Mon, 19 Feb 2024 01:44:48 +0000
Message-ID: <271493.c1951554778@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#issuecomment-1951554778
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that it's caused by esbuild. Maybe a good enough solution is per-platform hashes, like this:
> 
> https://github.com/NixOS/nixpkgs/blob/8ecf09944fe1cf1ce5b08d34dbcd134e5764f0f1/pkgs/by-name/ki/kiwitalk/package.nix#L67-L73


Yes, I have the same doubts about esbuild. Another way to deal with this is by building esbuild from source and using it, but I failed to implement this solution. One example is:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/pot/default.nix#L101-L112

@Misterio77 I attempted to implement a per-platform solution using the hash that worked on my machine, but it failed on ofborg.

My machine metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240217.84d981b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
