From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbird: 0.35.2 -> 0.36.3
Date: Wed, 22 Jan 2025 16:07:00 +0000
Message-ID: <375002.rc1925585729@nixpkgs.nixlore.dev>
In-Reply-To: <375002.patch.8f860dcd1725@nixpkgs.nixlore.dev>
References: <375002@nixpkgs.nixlore.dev> <375002.patch.8f860dcd1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375002#discussion_r1925585729
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -1,62 +1,69 @@
> [...]
> -    Cocoa
> -    IOKit
> -    Kernel
> -    UserNotifications
> -    WebKit
> -  ];
> +  buildInputs =
> +    with stdenv.hostPlatform;

`with` is actually an anti-pattern and should be used only for simple cases like in `meta.maintainers` below.
