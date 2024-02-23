From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: add withWaylandClipboard argument
Date: Fri, 23 Feb 2024 05:35:24 +0000
Message-ID: <287307.rc1500226926@nixpkgs.nixlore.dev>
In-Reply-To: <287307.rc1499899261@nixpkgs.nixlore.dev>
References: <287307@nixpkgs.nixlore.dev> <287307.rc1499899261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287307#discussion_r1500226926
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -7,6 +7,8 @@
>  , qtsvg
>  , nix-update-script
>  , fetchpatch
> +, kguiaddons
> +, withWaylandClipboard ? true

I _think_ not, as ArchLinux has this enabled by default. What makes me a bit doubtful is that this default isn't upstreamed.

I'd rather keep the option for anyone who runs into an issue. Using overrideAttrs to remove array entries seems fiddly to me. We can always remove the option once upstream removes it (or makes it the default).

I'll comment in the flameshot thread about making this the default.

If keeping the option is a no-go for now I'm also happy to remove it, as I personally have no use for it 😅
