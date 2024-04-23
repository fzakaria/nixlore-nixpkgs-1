From: "stvnliu" <stvnliu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.paperwork-backend
Date: Tue, 23 Apr 2024 14:51:29 +0000
Message-ID: <305476.c2072560770@nixpkgs.nixlore.dev>
In-Reply-To: <305476@nixpkgs.nixlore.dev>
References: <305476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305476#issuecomment-2072560770
X-GitHub-Login: stvnliu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce this issue on my system with the same error from Python.
```
[username@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source`
```
Also for reference, [this](https://gitlab.gnome.org/World/OpenPaperwork/paperwork/-/issues/1111) looks like a similar issue that jflesch only just released a [commit](https://gitlab.gnome.org/World/OpenPaperwork/paperwork/-/commit/abcebfe9714644d4e259e53b10e0e9417b5b864f) to solve 2 days ago. I'm not too familiar with how nixpkgs operates but [this line](https://github.com/NixOS/nixpkgs/blob/6143fc5eeb9c4f00163267708e26191d1e918932/pkgs/applications/office/paperwork/src.nix#L9) should be changed to the newest commit version, which should resolve the issue.
(edited to change errata)
