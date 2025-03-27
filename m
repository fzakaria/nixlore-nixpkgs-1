From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: 24.3-unstable-2024-08-28 -> 25.3
Date: Thu, 27 Mar 2025 09:35:50 +0000
Message-ID: <376421.c2757339449@nixpkgs.nixlore.dev>
In-Reply-To: <376421@nixpkgs.nixlore.dev>
References: <376421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376421#issuecomment-2757339449
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that this is problematic for overriding. When you override `dependencies` with `overridePythonAttrs`, it won't be reflected in the `NIX_PATH` we template into the file. Does anyone have an idea what an alternative could be to make this overridable? mkosi heavily relies on being overridden to fulfill its package manager dependencies.

/cc @FliegendeWurst 

https://github.com/NixOS/nixpkgs/blob/eccd2d52ed01c01f264be2430c79db4663da6c44/pkgs/tools/virtualization/mkosi/default.nix#L67

Fixing this would potentially also un-break `mkosi-full`.
