From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 17 Jan 2025 09:01:44 +0000
Message-ID: <274052.rc1919776294@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1919776294
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +    better-sqlite3 = {
> +      nativeBuildInputs = [ python3 ];
> +      postInstall = ''
> +        # build native sqlite bindings
> +        npm run build-release --offline --nodedir="${nodeSources}"
> +        find build -type f -exec \
> +          ${removeReferencesTo}/bin/remove-references-to \

```suggestion
          ${lib.getExe removeReferencesTo} \
```
