From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metal-stack-metalctl: init at 0.16.2
Date: Sat, 08 Jun 2024 02:55:54 +0000
Message-ID: <316080.rc1631840056@nixpkgs.nixlore.dev>
In-Reply-To: <316080.rc1631602074@nixpkgs.nixlore.dev>
References: <316080@nixpkgs.nixlore.dev> <316080.rc1631602074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316080#discussion_r1631840056
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metal-stack-metalctl/package.nix b/pkgs/by-name/me/metal-stack-metalctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "metal-stack-metalctl";
> +
> +  version = "0.16.2";
> +  gitversion = "tags/v0.16.2-0-gf9c3071";  # git describe --long --all
> +  gitsha = "f9c3071b";                     # git rev-parse --short=8 HEAD
> +  gittime = "2024-05-17T19:05:41+02:00";   # date --iso-8601=seconds

> How can I get 1 patch for all the suggested changes so that I can test it?

I do not know how to use the GitHub interface. I merely copy-paste the things, it is easier for me.

> And besides - why do you suggest this, what is wrong with the nix file? It builds and all tests ran ok.

"Builds and runs OK" is not the litmus test.

The attributes you created here are being used only at the ldflags definition.
It is a good practice to put the variables in the most restrictive scopes.

I don't know if you have read old manuals about avoiding global variables in structured programming. The idea here is the same: putting an attribute in a scope too far can make it interact in unexpected ways.
Also it gives a visual clue: the attributes are near of the code that references them.
