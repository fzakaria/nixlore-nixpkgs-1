From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cancelling a rebuild with --target-host and --build-host
Date: Thu, 01 May 2025 12:03:43 +0000
Message-ID: <403269.c2844714287@nixpkgs.nixlore.dev>
In-Reply-To: <403269@nixpkgs.nixlore.dev>
References: <403269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403269#issuecomment-2844714287
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, this is a good example on why pseudo-TTYs are bad. It mangles the stdout and stdin and now it tried to parse the result of the `nix copy` (that should be the resulting derivation, but now has the status of the copy process like `[0/1 built]`).

If you're proeficient in Python can you try to build the code without the SSH ControlPath and see if the issue persists? Basically commenting the following line should be sufficient:

https://github.com/NixOS/nixpkgs/blob/cbf354ec605639b14fea13cf7eb8ce5d3aaae766/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L109

You will also need to set `doCheck = false` to skip the tests since they will fail.
