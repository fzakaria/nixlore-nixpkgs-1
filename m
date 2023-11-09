From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Thu, 09 Nov 2023 18:25:54 +0000
Message-ID: <266270.c1804338426@nixpkgs.nixlore.dev>
In-Reply-To: <266270@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#issuecomment-1804338426
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about making `ensureDBOwnerhip` a list, and asserting that there is no overlap across users?

This would make the migration easier for users that _do_ have a different DB name and DB owner (one example I've seen multiple times, including in my own config, is having `gitea` use the `git` user to make the SSH address "prettier").
