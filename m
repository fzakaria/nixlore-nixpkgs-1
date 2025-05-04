From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: redirect cursor-url-handler.desktop to correct cursor binary path
Date: Sun, 04 May 2025 22:36:11 +0000
Message-ID: <403522.rc2072730122@nixpkgs.nixlore.dev>
In-Reply-To: <403522.patch.09ed5febd650@nixpkgs.nixlore.dev>
References: <403522@nixpkgs.nixlore.dev> <403522.patch.09ed5febd650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403522#discussion_r2072730122
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -159,6 +159,7 @@ stdenvNoCC.mkDerivation {
>  
>        # Fix the desktop file to point to the correct location
>        substituteInPlace $out/share/applications/cursor.desktop --replace-fail "/usr/share/cursor/cursor" "$out/bin/cursor"
> +      substituteInPlace $out/share/applications/cursor-url-handler.desktop --replace-fail "/usr/share/cursor/cursor" "$out/bin/cursor"

```suggestion
      substituteInPlace $out/share/applications/cursor-url-handler.desktop --replace-fail "/usr/share/cursor/cursor" "cursor"
```

some desktop managers like gnome like to _copy_ desktop entries to locations like `~/.local/share/autostart`, which risks full store paths becoming stale when the store is cleaned. Please use names that rely on PATH instead
