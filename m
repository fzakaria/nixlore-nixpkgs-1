From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: don't allocate coinciding subuid ranges with autoSubUidGidRange
Date: Sun, 11 May 2025 14:09:42 +0000
Message-ID: <386501.rc2083536125@nixpkgs.nixlore.dev>
In-Reply-To: <386501.patch.ee4fc8ad625e@nixpkgs.nixlore.dev>
References: <386501@nixpkgs.nixlore.dev> <386501.patch.ee4fc8ad625e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386501#discussion_r2083536125
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -259,6 +259,8 @@
>    to review the new defaults and description of
>    [](#opt-services.nextcloud.poolSettings).
>  
> +- In `users.users` allocation on systems with multiple users it could happen that collided with others. Now these users get new subuid ranges assigned. When this happens, a warning is issued on the first activation. If the subuids were used (e.g. with rootless container managers like podman), please change the ownership of affected files accordingly.

@leona-ya I feel like a few words are missing in "it could happen that collided with others" – should this say something like "it could happen that <ins>some users' allocated subuid ranges</ins> collided with others"? (I am trying to keep up with release notes and did not at first understand what this was trying to say)
