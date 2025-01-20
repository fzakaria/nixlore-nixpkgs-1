From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: remove 28, update apps
Date: Mon, 20 Jan 2025 03:48:07 +0000
Message-ID: <374902.c2601270530@nixpkgs.nixlore.dev>
In-Reply-To: <374902@nixpkgs.nixlore.dev>
References: <374902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374902#issuecomment-2601270530
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR (or more accurately its backport to NixOS-24.11) broke my Nextcloud installation (sort of) by updating the `notify_push` app without updating the associated package, which is still pending as #374191.

```
Jan 20 04:38:25 unimatrix-01 nextcloud-notify_push-post-start[1930]: ✓ redis is configured
Jan 20 04:38:25 unimatrix-01 nextcloud-notify_push-post-start[1930]: ✓ push server is receiving redis messages
Jan 20 04:38:25 unimatrix-01 nextcloud-notify_push-post-start[1930]: ✓ push server can load mount info from database
Jan 20 04:38:25 unimatrix-01 nextcloud-notify_push-post-start[1930]: ✓ push server can connect to the Nextcloud server
Jan 20 04:38:25 unimatrix-01 nextcloud-notify_push-post-start[1930]: ✓ push server is a trusted proxy
Jan 20 04:38:25 unimatrix-01 nextcloud-notify_push-post-start[1930]: 🗴 push server (version 0.7.0) is not the same version as the app (version 1.0.0).
```

I don't have that much experience with Nixpkgs, but is it possible to add some sort of check to prevent something like this from happening in the future?
