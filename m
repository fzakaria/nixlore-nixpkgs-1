From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: refactor linker data
Date: Sun, 05 May 2024 10:01:47 +0000
Message-ID: <305699.rc1590268678@nixpkgs.nixlore.dev>
In-Reply-To: <305699.rc1590209652@nixpkgs.nixlore.dev>
References: <305699@nixpkgs.nixlore.dev> <305699.rc1590209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305699#discussion_r1590268678
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
> @@ -7,7 +7,21 @@ buildGoModule rec {
> [...]
> +    hash = "sha256-MOFJnUjGocfHvO+8S/tcNEnXZBJdvk2oXU+gRNj3d1U=";
> +
> +    # Inspired by: https://github.com/NixOS/nixpkgs/blob/f2d7a289c5a5ece8521dd082b81ac7e4a57c2c5c/pkgs/applications/graphics/pdfcpu/default.nix#L20-L32
> +    # The trick used here is to write that information into files in `src`'s
> +    # `$out`, and then read them into the `ldflags`. We also delete the `.git`
> +    # directories in `src`'s $out afterwards, imitating what's done if
> +    # `leaveDotGit = false;`
> +    # %H -> commit hash; %cd -> committer date

Sure, thank you for the rewording :) I was mostly trying to 're-use' the original message. Next time I will try to provide more context :+1:
Btw, if you don't mind asking @AndersonTorres, where can I learn how to _correctly_ accept the suggested changes with the nixpkgs style? I've used the GitHub interface to commit the suggestion directly, pulled the branch locally and squashed the commit, but it triggers an unnecessary CI run. :/
I couldn't find anything about it in the contributor's documentation, but I could've easily missed something.
