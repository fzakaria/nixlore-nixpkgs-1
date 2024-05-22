From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-butler: init at 0.11.7
Date: Wed, 22 May 2024 09:58:29 +0000
Message-ID: <311361.rc1609662579@nixpkgs.nixlore.dev>
In-Reply-To: <311361.rc1609610755@nixpkgs.nixlore.dev>
References: <311361@nixpkgs.nixlore.dev> <311361.rc1609610755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311361#discussion_r1609662579
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-butler/package.nix b/pkgs/by-name/gi/git-butler/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "git-butler";
> +  version = "0.11.7";
> +  build_version = "889";
> +
> +  src = {
> +    x86_64-darwin = fetchurl {
> +      url =
> +        "https://releases.gitbutler.com/releases/release/${version}-${build_version}/macos/x86_64/GitButler_${version}_x64.dmg";

@msanft I see one problem with this method. The IA url isn't dynamic. The `data` part in the url cannot be determined at when building like `version` and `build_version` whose are dynamic. One line to change and all urls are up-to-date regardless of the system arch. I'm not quite sure it is an appropriate way when the base url can be dynamic across all systems.
