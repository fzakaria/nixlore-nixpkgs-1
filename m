From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: init at 0.25.2
Date: Wed, 25 Jun 2025 09:16:02 +0000
Message-ID: <417031.rc2166234977@nixpkgs.nixlore.dev>
In-Reply-To: <417031.rc2156330541@nixpkgs.nixlore.dev>
References: <417031@nixpkgs.nixlore.dev> <417031.rc2156330541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417031#discussion_r2166234977
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/caesura \
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.passthru.runtimeDeps}
> +  '';
> +
> +  passthru = {
> +    inherit runtimeDeps testSampleContent;

It does? As I noted, the test/install phases are using `finalAttrs`.
