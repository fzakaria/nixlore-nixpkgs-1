From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-tr-extractor: init at 1.12.1
Date: Tue, 08 Jul 2025 09:40:10 +0000
Message-ID: <423433.rc2191998442@nixpkgs.nixlore.dev>
In-Reply-To: <423433.patch.6493e3a43ffa@nixpkgs.nixlore.dev>
References: <423433@nixpkgs.nixlore.dev> <423433.patch.6493e3a43ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423433#discussion_r2191998442
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-tr-extractor/package.nix b/pkgs/by-name/sl/slint-tr-extractor/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A command-line tool for extracting translatable strings from .slint files and generating gettext-compatible translation files.";
> +    mainProgram = "slint-tr-extractor";
> +    homepage = "https://crates.io/crates/slint-tr-extractor";
> +    changelog = "https://github.com/slint-ui/slint/blob/master/CHANGELOG.md";

Changelog must point to a specific ref
```suggestion
    changelog = "https://github.com/slint-ui/slint/blob/v${finalAttrs.version}/CHANGELOG.md";
```
