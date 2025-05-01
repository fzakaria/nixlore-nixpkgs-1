From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cancelling a rebuild with --target-host and --build-host
Date: Thu, 01 May 2025 12:20:50 +0000
Message-ID: <403269.c2844734398@nixpkgs.nixlore.dev>
In-Reply-To: <403269@nixpkgs.nixlore.dev>
References: <403269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403269#issuecomment-2844734398
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that may work:

https://github.com/NixOS/nixpkgs/blob/cbf354ec605639b14fea13cf7eb8ce5d3aaae766/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L112

Add an `exec` before the command, so we ensure that the remote command is run by itself instead of inside a shell.
