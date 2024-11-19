From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Tue, 19 Nov 2024 07:37:00 +0000
Message-ID: <325824.rc1847784817@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1833964224@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1833964224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1847784817
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
> @@ -42,7 +42,7 @@ buildGoModule rec {
>      mainProgram = "museum";
>      platforms = platforms.linux;
>    };
> -  vendorHash = "sha256-Vz9AodHoClSmo51ExdOS4bWH13i1Sug++LQMIsZY2xY=";

> > Was this supposed to be updated in #354212 as well?
>
> Is this still open? Not sure what is missing.

If you don't touch the vendorHash of `museum/package.nix` in this PR, there is nothing to discuss about. But you do realize that in one of the revisions of _this_ PR, this change was present? This raises the suspicion that updating the vendor hash of the museum package is required after the update it had in #354212 - as usually both src and vendor hashes are updated in such version bump PRs.

Also, The fact that the `vendorHash` of `museum` is at the bottom of the expression, and not near the hash of the source, makes it easy to miss a lack of change to the `vendorHash`, which is almost always required in version bumps. Putting both hashes close to each other not only makes the diff slightly smaller and cleaner, but also guarantees that no reviewer will miss the fact that a vendor hash wasn't updated although the src _was_ updated.
