From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka: 7.0.0 -> 8.0.0
Date: Fri, 11 Oct 2024 14:53:12 +0000
Message-ID: <347878.rc1797074184@nixpkgs.nixlore.dev>
In-Reply-To: <347878.rc1796775655@nixpkgs.nixlore.dev>
References: <347878@nixpkgs.nixlore.dev> <347878.rc1796775655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347878#discussion_r1797074184
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
> @@ -85,11 +91,14 @@ let
>        install -Dm444 -t $out/share/metainfo data/com.github.qarmin.czkawka.metainfo.xml
>      '';
>  
> +    nativeInstallCheckInputs = [
> +      versionCheckHook

Hum...
The manual does not explain why the `versionCheckHook` should be preferred over the `passthru.tests.version`, it just states it in a mid-note without elaborating further.

"Prone to being forgotten" can be a more or less compelling argument for adding the check hook, but not for removing the passthru test.
Even because, specifically for Nixpkgs, ofBorg runs the passthru tests.

Further, the hook runs at "build time" while the passthru test is a derivation.

Let's keep both.
