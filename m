From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: fixup /etc permissions
Date: Mon, 13 Nov 2023 04:14:49 +0000
Message-ID: <267125.c1807450145@nixpkgs.nixlore.dev>
In-Reply-To: <267125@nixpkgs.nixlore.dev>
References: <267125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267125#issuecomment-1807450145
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

demo:
```nix
with import <nixpkgs> {};

buildFHSEnv {
  name = "demo";
  targetPkgs = pkgs: [
    pkgs.bash
  ];
}
```
before:
```
$ result/bin/demo -c 'stat /etc' | grep Uid
Access: (0700/drwx------)  Uid: ( 1000)   Gid: ( 1000)
```
after:
```
$ result/bin/demo -c 'stat /etc' | grep Uid
Access: (0755/drwxr-xr-x)  Uid: ( 1000)   Gid: ( 1000)
```
