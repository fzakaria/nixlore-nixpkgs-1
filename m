From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sat, 09 Dec 2023 21:31:39 +0000
Message-ID: <270372.rc1421573468@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1421573468
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  passthru.tests.help =
> +    runCommand "${pname}-test" {} ''
> +      ${nexus-mods-app}/bin/NexusMods.App --help
> +      touch $out
> +    '';
> +
> +  meta = with lib; {
> +    description = "Game mod installer, creator and manager";

```suggestion
    description = "Game mod installer, creator and manager";
    mainProgram = "NexusMods.App";
```
I think this can be set so one could run `nix run nixpkgs#nexus-mods-app`.
