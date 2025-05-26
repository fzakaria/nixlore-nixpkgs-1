From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Mon, 26 May 2025 00:21:58 +0000
Message-ID: <410675.rc2106352564@nixpkgs.nixlore.dev>
In-Reply-To: <410675.rc2106273238@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev> <410675.rc2106273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#discussion_r2106352564
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -100,6 +68,18 @@ buildGoModule rec {
> [...]
> +      makeDesktopItem \
> +        --name "GURPS Character Sheet" \
> +        --exec "gcs" \
> +        --comment "${meta.description}" \
> +        --desktop-file $out/share/applications/gcs.desktop \
> +        --categories "Game;Roleplaying;"
> +    ''}
> +

If you take a closer look at https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+makeDesktopItem&type=code you might see that it is `makeDesktopItem` is used very differently.

Have you tried rebuilding the app on darwin after pushing the latest changes? Because the package doesn't build currently, since `makeDesktopItem` does not belong in `nativeBuildInputs`.

---

In any case, I have discovered that the application itself generates the `.desktop` file during runtime into `~/.local/share/applications`.
IMO this is bad practice, and I have a patch that makes it generate the files during build time. However it is pretty complicated, so I'll open a different PR for that.

So, I ask you that you revert the latest changes (adding the makeDesktopItem logic) and only keep the changes related to the version bump.
