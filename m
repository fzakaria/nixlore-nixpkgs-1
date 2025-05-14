From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: don't allocate coinciding subuid ranges with autoSubUidGidRange
Date: Wed, 14 May 2025 20:14:47 +0000
Message-ID: <386501.rc2089672773@nixpkgs.nixlore.dev>
In-Reply-To: <386501.rc2083536125@nixpkgs.nixlore.dev>
References: <386501@nixpkgs.nixlore.dev> <386501.rc2083536125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386501#discussion_r2089672773
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -259,6 +259,8 @@
>    to review the new defaults and description of
>    [](#opt-services.nextcloud.poolSettings).
>  
> +- In `users.users` allocation on systems with multiple users it could happen that collided with others. Now these users get new subuid ranges assigned. When this happens, a warning is issued on the first activation. If the subuids were used (e.g. with rootless container managers like podman), please change the ownership of affected files accordingly.

Yes, you are right. A better sentence should be

In `users.users` subuid allocation on systems with multiple users it could happen that some users' allocated subuid ranges collided with others.
