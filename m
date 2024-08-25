From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qidi-slicer-bin: init at 1.2.0
Date: Sun, 25 Aug 2024 12:52:32 +0000
Message-ID: <337224.rc1730330486@nixpkgs.nixlore.dev>
In-Reply-To: <337224.patch.80903fe41a5a@nixpkgs.nixlore.dev>
References: <337224@nixpkgs.nixlore.dev> <337224.patch.80903fe41a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337224#discussion_r1730330486
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-slicer-bin/package.nix b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    ln -s "$out/bin/qidi-slicer" "$out/bin/qidi-gcodeviewer"
> +    install -m 444 -D ${appimageContents}/QIDISlicer.desktop $out/share/applications/QIDISlicer.desktop
> +    install -m 444 -D ${appimageContents}/usr/bin/resources/icons/QIDISlicer.svg $out/share/icons/hicolor/scalable/apps/QIDISlicer.svg
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

https://github.com/NixOS/nixpkgs/issues/208242
