From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Fri, 17 May 2024 13:40:44 +0000
Message-ID: <311799.rc1605025023@nixpkgs.nixlore.dev>
In-Reply-To: <311799.rc1601757270@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev> <311799.rc1601757270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#discussion_r1605025023
X-GitHub-Login: cameronraysmith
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

Many thanks for your review @RaghavSood . That sounds like a good idea. For now I will just mention the need to retain the hard-coded association between the version tag and its sha-1 head as the rev in a new comment. I could see an argument for transitioning to `leaveDotGit = true` and extracting the sha-1 with the git cli if you or anyone else feel there should be a strong preference for that.

https://github.com/NixOS/nixpkgs/blob/5592665ee35133346f5c0fd93541a27af4f776c9/pkgs/by-name/ra/ratchet/package.nix#L11-L18
