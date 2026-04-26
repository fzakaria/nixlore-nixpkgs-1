From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 21.03 -> 23.03
Date: Sun, 26 Apr 2026 06:01:12 +0000
Message-ID: <375033.rc3143062480@nixpkgs.nixlore.dev>
In-Reply-To: <375033.rc3142880534@nixpkgs.nixlore.dev>
References: <375033@nixpkgs.nixlore.dev> <375033.rc3142880534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375033#discussion_r3143062480
X-GitHub-Login: wolfgangwalther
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

oh, wow :D
