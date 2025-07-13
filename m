From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scx.full: 1.0.13 -> 1.0.14
Date: Sun, 13 Jul 2025 20:47:12 +0000
Message-ID: <424862.c3067293016@nixpkgs.nixlore.dev>
In-Reply-To: <424862@nixpkgs.nixlore.dev>
References: <424862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424862#issuecomment-3067293016
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/424862/merge#nixosTests.scx --print-out-paths
warning: killing stray builder process 159619 ()...
warning: killing stray builder process 159696 ()...
warning: killing stray builder process 159697 ()...
warning: killing stray builder process 159699 ()...
warning: killing stray builder process 159700 ()...
warning: killing stray builder process 159703 ()...
error: cycle detected in build of '/nix/store/7k4390h4rf4i5dr0yr6v2jnx0k69kmz3-scx_cscheds-1.0.14.drv' in the references of output 'dev' from output 'out'

```

Nix info on the Nix community builder.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11.20250711.1bd4d0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/9kjmc1d0zgi9b53nk9dif5965nq3app5-source`
 
 There wasn't any error as far as I remember the last time I tried this. I guess something changed on the Nix side.
 
 The only place where it could create a cycle as far I can think of is: https://github.com/NixOS/nixpkgs/blob/9807714d6944a957c2e036f84b0ff8caf9930bc0/pkgs/os-specific/linux/scx/scx_cscheds.nix#L117-L121 where we are building libbpf and the way we are importing these files from the dev output and then using it in rustscheds.
 
 This had to be done this way as the rust binaries wouldn't run properly without properly linking of the compiled libbpf.
 
 I am currently busy with real life and exams, so I can not investigate this right now.
