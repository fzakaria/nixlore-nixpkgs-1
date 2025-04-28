From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-viewer: init at 1.11.0
Date: Mon, 28 Apr 2025 20:51:48 +0000
Message-ID: <402503.rc2064645560@nixpkgs.nixlore.dev>
In-Reply-To: <402503.patch.3f6fb6814c8a@nixpkgs.nixlore.dev>
References: <402503@nixpkgs.nixlore.dev> <402503.patch.3f6fb6814c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402503#discussion_r2064645560
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-viewer/package.nix b/pkgs/by-name/sl/slint-viewer/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Viewer for .slint files from the Slint Project";
> +    mainProgram = "slint-viewer";
> +    homepage = "https://crates.io/crates/slint-viewer";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

The github page also mentions that Windows is supported. Current it doesn't build in nixpkgs due to Python 3.12 being broken for cross though, but that's not slint's fault.
https://github.com/NixOS/nixpkgs/blob/1e0230733b61c776d840f0fdcae0ca0b703c75f6/pkgs/development/interpreters/python/cpython/default.nix#L827-L830
