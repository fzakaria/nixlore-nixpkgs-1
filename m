From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: fix the use of strncpy when using -X
Date: Tue, 25 Feb 2025 00:32:58 +0000
Message-ID: <384846.rc1968622956@nixpkgs.nixlore.dev>
In-Reply-To: <384846.patch.9f28f1d93c44@nixpkgs.nixlore.dev>
References: <384846@nixpkgs.nixlore.dev> <384846.patch.9f28f1d93c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384846#discussion_r1968622956
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screen/buffer-overflow-SendCmdMessage.patch b/pkgs/tools/misc/screen/buffer-overflow-SendCmdMessage.patch
> @@ -0,0 +1,22 @@
> +--- a/attacher.c	2025-02-24 20:15:31.701820351 +0100

seems like the patch can just use memcpy given that the sizes are already checked:

```diff
diff --git a/attacher.c b/attacher.c
index d8de9d4..5fb3ee2 100644
--- a/attacher.c
+++ b/attacher.c
@@ -462,7 +462,7 @@ void SendCmdMessage(char *sty, char *match, char **av, int query)
 		len = strlen(*av) + 1;
 		if (p + len >= m.m.command.cmd + ARRAY_SIZE(m.m.command.cmd) - 1)
 			break;
-		strncpy(p, *av, MAXPATHLEN);
+		memcpy(p, *av, len);
 		p += len;
 	}
 	*p = 0;

```
