From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate-bin: init at 0.8.3
Date: Thu, 09 May 2024 17:31:09 +0000
Message-ID: <293256.rc1595764026@nixpkgs.nixlore.dev>
In-Reply-To: <293256.patch.883dd23ab0eb@nixpkgs.nixlore.dev>
References: <293256@nixpkgs.nixlore.dev> <293256.patch.883dd23ab0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293256#discussion_r1595764026
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terramate-bin/package.nix b/pkgs/by-name/te/terramate-bin/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/terramate version
> +    $out/bin/terramate-ls -version
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = with lib; {

Remove `with lib;`
See: https://github.com/NixOS/nixpkgs/issues/208242
