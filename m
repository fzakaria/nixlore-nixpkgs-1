From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: make houdini run again
Date: Sat, 04 Jan 2025 12:06:35 +0000
Message-ID: <370461.c2571268846@nixpkgs.nixlore.dev>
In-Reply-To: <370461@nixpkgs.nixlore.dev>
References: <370461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370461#issuecomment-2571268846
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `versionCheckHook` to nativeBuildInputs and set `doInstallCheck = true` make `Using versionCheckHook` appears in `nix log .#houdini`. 

However, `nix eval .#houdini.doInstallCheck` gives `false`, which means also hook is added, `doInstallCheck` is not passed to the final derivation.
