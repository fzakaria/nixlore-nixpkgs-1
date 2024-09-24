From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Tue, 24 Sep 2024 20:36:58 +0000
Message-ID: <344298.rc1774062355@nixpkgs.nixlore.dev>
In-Reply-To: <344298.patch.32840a8e3271@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev> <344298.patch.32840a8e3271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#discussion_r1774062355
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaphammer/package.nix b/pkgs/by-name/ea/eaphammer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    makeWrapper ${python3}/bin/python $out/bin/eaphammer \
> +      --add-flags "$out/share/eaphammer/eaphammer" \
> +      --prefix PYTHONPATH : ${python3Packages.makePythonPath propagatedBuildInputs}
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Targeted evil twin attacks against WPA2-Enterprise networks. Indirect wireless pivots using hostile portal attacks";

description should be only one sentence https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
