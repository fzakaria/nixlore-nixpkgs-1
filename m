From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Sun, 02 Jun 2024 12:43:17 +0000
Message-ID: <316647.rc1623403307@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623394022@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623394022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1623403307
X-GitHub-Login: nessdoor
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

I need it to set the description from the `meta` block as a comment for the desktop file.

What is the benefit of `finalAttrs`? So that a user can override the arguments passed to the derivation and have them reflected by the recursively-inherited attributes? I am not an expert in things that involve fixed-point recursions.
I'll introduce the `finalAttrs` form at the next force-push, as soon as I hear back from you.
