From: "Runeword" <Runeword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: windsurf
Date: Mon, 23 Dec 2024 10:42:01 +0000
Message-ID: <356478.c2559417152@nixpkgs.nixlore.dev>
In-Reply-To: <356478@nixpkgs.nixlore.dev>
References: <356478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356478#issuecomment-2559417152
X-GitHub-Login: Runeword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the workaround suggested by @KenMacD works for me, but does not allow me to have windsurf AND vscode installed at the same time. I have to pick one, otherwise I get this:
> 
> ```
>  > error: collision between `/nix/store/8knxzfhsqj3pddhscq2k14nc1gq0ba33-vscode-1.96.0/lib/vscode/icudtl.dat' and `/nix/store/19k4qjs653h05fx7pwrrics57ri3ggyh-windsurf-1.1.1/lib/vscode/icudtl.dat'
> ```

Same for me, solved this issue with the following code
```
home.packages = with pkgs; [
vscode
(lib.hiPrio windsurf)
]
```
