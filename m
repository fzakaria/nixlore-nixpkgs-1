From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileSystems: add enable option
Date: Thu, 18 Apr 2024 19:27:02 +0000
Message-ID: <301915.c2065054097@nixpkgs.nixlore.dev>
In-Reply-To: <301915@nixpkgs.nixlore.dev>
References: <301915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301915#issuecomment-2065054097
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this PR, I think the only solutions I have are:

- override all of `boot.specialFilesystems` and hardcode in my code the definitions of `/run/keys`, `/run/wrappers` etc

- use `disabledModules` on `filesystems.nix` and reimport a patched version using something like `(pkgs.applyPatches {...}).path + "...../filesystems.nix"` with this PR as a patch.
