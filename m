From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Fri, 12 Jul 2024 08:13:22 +0000
Message-ID: <323696.rc1675486984@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1668040772@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1668040772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1675486984
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    copyDesktopItems
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    fontconfig
> +    systemd
> +  ];

The GUI requires all of those (could be one or two that are not required anymore, but at the time it was the bare minimum).

I'm curious about not needing `systemd` as an input. I recall it being required for USB devices to work at all (since it provides libudev). Would you mind checking that you can connect hardware without it?

Sorry for the back and forth.
