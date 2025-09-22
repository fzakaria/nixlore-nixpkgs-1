From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Mon, 22 Sep 2025 20:26:00 +0000
Message-ID: <330457.rc2370224001@nixpkgs.nixlore.dev>
In-Reply-To: <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.patch.075850d3be5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r2370224001
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/verify.nix b/pkgs/build-support/fetchgit/verify.nix
> @@ -0,0 +1,89 @@
> [...]
> +    gpgWithKeys = writeShellApplication {
> +      name = "gpgWithKeys";
> +      runtimeInputs = [
> +        gnupg
> +        gitOnRepo
> +      ];
> +      text = ''
> +        committerTime="$(gitOnRepo -c core.pager=cat log --format="%cd" --date=raw -n 1 ${revWithTag})"

`core.pager` shouldn't need to be set here; I think that adds complexity for no gain.
