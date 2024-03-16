From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 4.8.1 -> 4.9.4, build from source, rename package
Date: Sat, 16 Mar 2024 03:31:54 +0000
Message-ID: <279795.rc1527045880@nixpkgs.nixlore.dev>
In-Reply-To: <279795.patch.a391b6ba1449@nixpkgs.nixlore.dev>
References: <279795@nixpkgs.nixlore.dev> <279795.patch.a391b6ba1449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279795#discussion_r1527045880
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  # based on desktop file found in the published AppImage archive
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "blockbench";
> +      exec = "blockbench --no-sandbox %U";

I don't like the `--no-sandbox`, we probably don't need it.
(Pushed a fix)
