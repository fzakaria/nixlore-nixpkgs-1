From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: provide multiple versions
Date: Thu, 28 Dec 2023 08:50:06 +0000
Message-ID: <276292.rc1437485371@nixpkgs.nixlore.dev>
In-Reply-To: <276292.rc1435900445@nixpkgs.nixlore.dev>
References: <276292@nixpkgs.nixlore.dev> <276292.rc1435900445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276292#discussion_r1437485371
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
> @@ -1,50 +1,69 @@
> [...]
> +
> +      src =
> +        let
> +          mcVersion = lib.versions.pad 3 version;
> +          buildNum = builtins.elemAt (lib.splitVersion version) 3;
> +        in
> +        fetchurl {
> +          url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";

Puh, hard to say...
Generally speaking: pinning a specific version is quite important when hosting a Minecraft server.

That being said:
I don't think that is a big problem.
Because of the nix store (hash does not change), only new installs would fail. People using overrides would easily be able to look up what has changed.
As I demonstrated above, overrides get simplified by this PR too!

In my opinion:
This syntax makes it easier for new users.
People already having overrides will know how to change them, especially since they are now easier... (we could even add a comment with an example in theory?).
