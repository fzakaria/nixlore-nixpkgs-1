From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 14 Aug 2024 12:16:54 +0000
Message-ID: <330589.rc1716821042@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1714829169@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1714829169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1716821042
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -90,7 +94,7 @@ genericBuild ({
>      in
>      if unstableVersionInNixFormat
>      then date + "." + time
> -    else version;
> +    else finalAttrs.version);
>  
>    preUnpack = ''

`preUnpack` suggests the idea we need to some preparation to the source so that it can be unpacked by the unpack phase of the builder we are dealing with. Further, this unpack phase is, at least conceptually, a black box.

Think in something like "oh the unpacker does not like dashes in the filename, let's change it to underscores first!" The `preUnpack` would change the filename, so that it can be passed to the black box.

So I would follow the same as I said to postInstall:  `+`  instead of `or`.
