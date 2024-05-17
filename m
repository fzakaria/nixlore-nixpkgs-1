From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Fri, 17 May 2024 02:17:43 +0000
Message-ID: <311799.rc1604258691@nixpkgs.nixlore.dev>
In-Reply-To: <311799.rc1601757270@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev> <311799.rc1601757270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#discussion_r1604258691
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildGoModule rec {
> +  pname = "ratchet";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sethvargo";
> +    repo = "ratchet";
> +    rev = "d57cc1a53c022d3f87c4820bc6b64384a06c8a07";

The other option would be to add `leaveDotGit = true;` to `src`, then get the commit hash for the specified tag using normal git commands.

This works too, however.

In either case, I would suggest adding a around `src` so that anyone updating the package or reviewing automated/proposed updates is aware of this and knows to look for the hash instead of the tag
