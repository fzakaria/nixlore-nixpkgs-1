From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: unpin electron
Date: Wed, 19 Jun 2024 13:10:29 +0000
Message-ID: <320862.rc1646179361@nixpkgs.nixlore.dev>
In-Reply-To: <320862.rc1646171131@nixpkgs.nixlore.dev>
References: <320862@nixpkgs.nixlore.dev> <320862.rc1646171131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320862#discussion_r1646179361
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -4,7 +4,7 @@
>  , appimageTools
>  , makeWrapper
>  # graphs will not sync without matching upstream's major electron version
> -, electron_27
> +, electron_28

> as i understand we should define the electron version at the top.

No. That messes with override interface. Don't do that.

Just unpin it and test it.

If you are to pin a version, do it at `callPackage` (top-level).
