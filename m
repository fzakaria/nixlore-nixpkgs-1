From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Sat, 30 Mar 2024 18:25:38 +0000
Message-ID: <299579.rc1545473773@nixpkgs.nixlore.dev>
In-Reply-To: <299579.patch.cbb8a7c89b94@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev> <299579.patch.cbb8a7c89b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1545473773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +  postFixup = ''
> +    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
> +    moveToOutput "share/doc" "$devdoc"
> +  '';
> +
> +  passthru = {
> +    updateScript = gnome.updateScript {

The GNOME update script only works for projects that have releases on GNOME FTP servers.
