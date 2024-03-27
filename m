From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Battery drains quickly in s2idle sleep mode
Date: Wed, 27 Mar 2024 19:00:49 +0000
Message-ID: <299464.c2023734973@nixpkgs.nixlore.dev>
In-Reply-To: <299464@nixpkgs.nixlore.dev>
References: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464#issuecomment-2023734973
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I was able to add:
```
systemd.package = (import inputs.nixpkgs-23-11 {inherit system;}).systemd;
```
where the flake input is `nixpkgs-23-11.url = "nixpkgs/nixos-23.11";`. I could successfully reboot, hopefully I will not have weird side effects ^^ Otherwise I can try to recompile it with `overrideAttr` to change the version.
