From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.*: update, add update script
Date: Sat, 20 Apr 2024 15:09:07 +0000
Message-ID: <293704.rc1573313257@nixpkgs.nixlore.dev>
In-Reply-To: <293704.rc1573096581@nixpkgs.nixlore.dev>
References: <293704@nixpkgs.nixlore.dev> <293704.rc1573096581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293704#discussion_r1573313257
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/update.py b/pkgs/servers/x11/xorg/update.py
> @@ -0,0 +1,116 @@
> [...]
> +    lines_tarballs = f.readlines()
> +
> +updated_tarballs = []
> +changes = {}
> +changes_text = []
> +for line in lines_tarballs:
> +    line = line.rstrip("\n")
> +    if any(line.startswith(frag) for frag in [mirror, lurl]):

This was the bug. Lines should be always added to tarballs file, with or without changes.
