From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Tue, 17 Jun 2025 06:26:55 +0000
Message-ID: <417048.rc2151422400@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2150145247@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2150145247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2151422400
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix b/pkgs/by-name/jo/joplin-desktop/source/buildPlugin.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchzip {
> +    inherit url hash;
> +    postFetch = ''
> +      # Add missing integrity and resolved fields
> +      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
> +    '';
> +  };
> +  package = (lib.importJSON (src + "/package.json")) // {

`importNpmLock` is not used in nixpkgs AFAICT. It (IFD in general) isn't allowed in nixpkgs, though not really documented. (#195350)
