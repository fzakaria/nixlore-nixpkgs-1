From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: fix the use of strncpy when using -X
Date: Tue, 25 Feb 2025 00:39:37 +0000
Message-ID: <384846.rc1968627613@nixpkgs.nixlore.dev>
In-Reply-To: <384846.rc1968622956@nixpkgs.nixlore.dev>
References: <384846@nixpkgs.nixlore.dev> <384846.rc1968622956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384846#discussion_r1968627613
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screen/buffer-overflow-SendCmdMessage.patch b/pkgs/tools/misc/screen/buffer-overflow-SendCmdMessage.patch
> @@ -0,0 +1,22 @@
> +--- a/attacher.c	2025-02-24 20:15:31.701820351 +0100

Hmm, true. Maybe should still replace break with panic because dropping a part of the arguments looks like a worse failure mode than just failing outright.
