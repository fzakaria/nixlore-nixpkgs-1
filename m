From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellytui: init at 0.1.5
Date: Mon, 26 May 2025 04:59:12 +0000
Message-ID: <410908.rc2106512107@nixpkgs.nixlore.dev>
In-Reply-To: <410908.patch.19ab30919ff0@nixpkgs.nixlore.dev>
References: <410908@nixpkgs.nixlore.dev> <410908.patch.19ab30919ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410908#discussion_r2106512107
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellytui/package.nix b/pkgs/by-name/je/jellytui/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    wrapProgram $out/bin/jellytui \
> +      --prefix PATH : ${lib.makeBinPath [ mpv ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "TUI client for Jellyfin, using mpv";
> +    homepage = "https://github.com/tyrantlink/jellytui";
> +    license = licenses.gpl3Only;

```suggestion
  meta = {
    description = "TUI client for Jellyfin, using mpv";
    homepage = "https://github.com/tyrantlink/jellytui";
    license = lib.licenses.gpl3Only;
```
