From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: allow custom java -Xmx value
Date: Thu, 31 Oct 2024 19:33:56 +0000
Message-ID: <352597.rc1825071310@nixpkgs.nixlore.dev>
In-Reply-To: <352597.patch.100a0fa0af68@nixpkgs.nixlore.dev>
References: <352597@nixpkgs.nixlore.dev> <352597.patch.100a0fa0af68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352597#discussion_r1825071310
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
> @@ -12,6 +12,7 @@
>    glib,
>    webkitgtk_4_0,
>    glib-networking,
> +  settings ? { Xmx = "1024m"; },

Given that this supports only xmx we should not make this an attribute and just have a key like override_xmx
