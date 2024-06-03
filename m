From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 14:50:22 +0000
Message-ID: <316647.rc1624597928@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623394022@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623394022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624597928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +      mv protege-desktop/target/protege-${version}-platform-independent/Protege-${version} $out
> +
> +      runHook postInstall
> +    '';
> +  };
> +in
> +stdenvNoCC.mkDerivation rec {

> Unfortunately it seems that the `finalAttrs` form is not supported by `buildMavenPackage`. I will use a simple `let ... in`, instead, unless you can suggest a way to obtain the same end result?

Right, there is no other choice for this builder unfortunately.
