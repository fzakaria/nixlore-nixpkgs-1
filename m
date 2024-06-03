From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 12:13:34 +0000
Message-ID: <316647.rc1624312706@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623394022@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623394022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624312706
X-GitHub-Login: AndersonTorres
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

> So that a user can override the arguments passed to the derivation and have them reflected by the recursively-inherited attributes?

Yes, this is one of benefits of finalAttrs design pattern.

But this is not only about the benefits of finalAttrs, but mainly about the drawbacks of `rec`:

https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec
