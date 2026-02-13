From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-map-editor: init at 5.0.0-beta15
Date: Fri, 13 Feb 2026 17:31:06 +0000
Message-ID: <422025.rc2805316300@nixpkgs.nixlore.dev>
In-Reply-To: <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
References: <422025@nixpkgs.nixlore.dev> <422025.patch.ca30d64975ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422025#discussion_r2805316300
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraria-map-editor/package.nix b/pkgs/by-name/te/terraria-map-editor/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    dotnet publish \
> +      src/TEdit5/TEdit5.csproj \
> +      --configuration Release \
> +      --runtime linux-x64 \

you should be able to make this work correctly for other platforms by looking at the value of `stdenv.hostPlatform.system` (although actually in this case I think stdenvNoCC would be better since you aren't actually using the compiler part)
