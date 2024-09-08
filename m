From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:34:12 +0000
Message-ID: <276662.rc1749101884@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749093658@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749093658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749101884
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
> @@ -52,6 +53,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    python = runCommand "${finalAttrs.pname}-test-python" { } ''
> +      ${python3.withPackages (ps: [ ps.bytesize ])}/bin/python -c 'import bytesize'
> +      touch $out
> +    '';
> +  };

This doesn't look right. `pythonImportChecks` is mentioned exactly once in all of nixpkgs. Maybe it has been renamed?
