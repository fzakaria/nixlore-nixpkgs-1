From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 15 Aug 2024 12:53:45 +0000
Message-ID: <285941.rc1718362379@nixpkgs.nixlore.dev>
In-Reply-To: <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev> <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#discussion_r1718362379
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/mono/default.nix b/pkgs/development/tools/godot/4/mono/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    substituteInPlace "$out/share/applications/org.godotengine.Godot4-Mono.desktop" \
> +      --replace "Exec=godot" "Exec=$out/bin/godot4-mono" \
> +      --replace "Godot Engine" "Godot Engine ${version} (Mono, $(echo "${withPrecision}" | sed 's/.*/\u&/') Precision)"
> +    cp icon.svg "$out/share/icons/hicolor/scalable/apps/godot.svg"
> +    cp icon.png "$out/share/icons/godot.png"
> +    '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
