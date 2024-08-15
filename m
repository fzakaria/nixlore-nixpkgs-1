From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 15 Aug 2024 12:55:43 +0000
Message-ID: <285941.rc1718365754@nixpkgs.nixlore.dev>
In-Reply-To: <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev> <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#discussion_r1718365754
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/mono/default.nix b/pkgs/development/tools/godot/4/mono/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    cp -r bin/GodotSharp/ $out/bin/
> +
> +    installManPage misc/dist/linux/godot.6
> +
> +    mkdir -p "$out"/share/{applications,icons/hicolor/scalable/apps}
> +    cp misc/dist/linux/org.godotengine.Godot.desktop "$out/share/applications/org.godotengine.Godot4-Mono.desktop"
> +    substituteInPlace "$out/share/applications/org.godotengine.Godot4-Mono.desktop" \
> +      --replace "Exec=godot" "Exec=$out/bin/godot4-mono" \

```suggestion
      --replace "Exec=godot" "Exec=$out/bin/godot4-mono" \
```
`--replace` is deprecated.
