From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scalafix: 0.10.0 -> 0.12.0
Date: Thu, 18 Apr 2024 05:28:16 +0000
Message-ID: <301909.rc1570002977@nixpkgs.nixlore.dev>
In-Reply-To: <301909.patch.1076af3b622c@nixpkgs.nixlore.dev>
References: <301909@nixpkgs.nixlore.dev> <301909.patch.1076af3b622c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301909#discussion_r1570002977
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
> @@ -1,47 +1,52 @@
> [...]
> +        --zsh  <($out/bin/${finalAttrs.pname} --zsh)
> +    '';
> 
> -  installCheckPhase = ''
> -    $out/bin/${baseName} --version | grep -q "${version}"
> -  '';
> +    installCheckPhase = ''
> +      $out/bin/${finalAttrs.pname} --version | grep -q "${finalAttrs.version}"

This logic can be moved into `passthru.tests` with `testers.testVersion`.
