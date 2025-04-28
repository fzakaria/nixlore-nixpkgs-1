From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-tui: adopt, move to by-name, modernize
Date: Mon, 28 Apr 2025 21:05:02 +0000
Message-ID: <402310.rc2064730018@nixpkgs.nixlore.dev>
In-Reply-To: <402310.patch.8db91291321b@nixpkgs.nixlore.dev>
References: <402310@nixpkgs.nixlore.dev> <402310.patch.8db91291321b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402310#discussion_r2064730018
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
> @@ -5,19 +5,16 @@
> [...]
>    pname = "twitch-tui";
>    version = "2.6.19";
>  
>    src = fetchFromGitHub {
>      owner = "Xithrius";
> -    repo = pname;
> -    tag = "v${version}";
> +    repo = finalAttrs.pname;

referencing pname is bad, see https://github.com/NixOS/nixpkgs/issues/277994
