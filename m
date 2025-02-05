From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add an extraPackages option
Date: Wed, 05 Feb 2025 11:11:41 +0000
Message-ID: <371084.rc1942679256@nixpkgs.nixlore.dev>
In-Reply-To: <371084.patch.7cd6171d76ed@nixpkgs.nixlore.dev>
References: <371084@nixpkgs.nixlore.dev> <371084.patch.7cd6171d76ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371084#discussion_r1942679256
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1072,7 +1081,16 @@ in {
> [...]
> +            PATH = lib.makeBinPath (
> +              [
> +                "/run/wrappers"
> +                "/nix/var/nix/profiles/default"
> +                "/run/current-system/sw"
> +                "/usr"
> +                "" # adds "/bin" to PATH
> +              ]

What I meant with

> but I'd very much prefer to have one of extraPackages or systemPackages for that.

was to either use these paths xor extraPackages for everything.

Given we have an agreement to go for extraPackages, I'd suggest:

* we add a warning to the release notes about the removal of these paths in 25.11 (to the 25.05 release notes)
* remove this section again
* and use `extraPackages` everywhere, as mentioned above.
