From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: Doesn't take into account repo files checked out elsewhere than besides the `.git` (read bare) folder
Date: Sun, 06 Jul 2025 13:50:29 +0000
Message-ID: <422940.c3041666024@nixpkgs.nixlore.dev>
In-Reply-To: <422940@nixpkgs.nixlore.dev>
References: <422940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422940#issuecomment-3041666024
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suspected cause

https://github.com/NixOS/nixpkgs/blob/bd1b503584438365b59c8c36c337001ac6886cf3/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py#L78-L79

This `gitdir` can be a relative path, which should be resolved relative to the worktree, not the current dir
