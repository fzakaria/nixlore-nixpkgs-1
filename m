From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: don't allocate coinciding subuid ranges with autoSubUidGidRange
Date: Sat, 17 May 2025 15:22:24 +0000
Message-ID: <386501.rc2094148405@nixpkgs.nixlore.dev>
In-Reply-To: <386501.rc2083536125@nixpkgs.nixlore.dev>
References: <386501@nixpkgs.nixlore.dev> <386501.rc2083536125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386501#discussion_r2094148405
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

Opened https://github.com/NixOS/nixpkgs/pull/408018 – thank you!
