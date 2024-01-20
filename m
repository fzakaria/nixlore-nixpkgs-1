From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-term: unstable-2023-12-26 -> 0-unstable-2024-01-19
Date: Sat, 20 Jan 2024 02:37:58 +0000
Message-ID: <281864.rc1460154979@nixpkgs.nixlore.dev>
In-Reply-To: <281864.rc1460093616@nixpkgs.nixlore.dev>
References: <281864@nixpkgs.nixlore.dev> <281864.rc1460093616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281864#discussion_r1460154979
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
> @@ -71,23 +69,33 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      homepage = "https://github.com/pop-os/cosmic-term";
>      description = "Terminal for the COSMIC Desktop Environment";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ ahoneybun ];
> +    maintainers = with maintainers; [ ahoneybun nyanbinary ];

I'm sorry to still be nitpicking about this, but I think keeping git history clean is somewhat important considering the size of the project.

I don't think there's good reason to add `nyabinary` in the first commit, just to fix the name to `nyanbinary` in the second commit. It would be better to create a commit named `cosmic-term: add nyanbinary to maintainers`, and drop the change altogether for the first commit.

Secondly, there seems to be a change to the version number in the `fix co-maintainer name` commit without any new rev or hash. Is this intended to be a new version, or did you miss on the first date? Either way, I think this should be moved back into the first commit.

Feel free to ask if you need any help with git fu.
