From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 21.03 -> 23.03
Date: Sun, 26 Apr 2026 02:33:43 +0000
Message-ID: <375033.rc3142880534@nixpkgs.nixlore.dev>
In-Reply-To: <375033.patch.45869faf89fb@nixpkgs.nixlore.dev>
References: <375033@nixpkgs.nixlore.dev> <375033.patch.45869faf89fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375033#discussion_r3142880534
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
> @@ -57,12 +65,23 @@ mkDerivation rec {
> [...]
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "env QT_QPA_PLATFORM=minimal ${lib.getExe finalAttrs.finalPackage} --version";
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  passthru = {

OH NO
