From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` and `nix build` use different TMPDIR for builddirs
Date: Tue, 17 Dec 2024 17:17:23 +0000
Message-ID: <293114.c2549084938@nixpkgs.nixlore.dev>
In-Reply-To: <293114@nixpkgs.nixlore.dev>
References: <293114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293114#issuecomment-2549084938
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This keeps biting me when building mongo (shudder). The size of the src and the 20GB or so each `ld` invocation requires (which run in parallel) will just kill the system.

`nix.settings.cores=1;` or `nixos-rebuild --cores 1` will help, but my other 15 cores feel left out.
