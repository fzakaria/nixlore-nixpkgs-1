From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:06:23 +0000
Message-ID: <276662.rc1749093658@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.387bdb9c5e5b@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.387bdb9c5e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749093658
X-GitHub-Login: Aleksanaa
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

```suggestion
  pythonImportsCheck = [ "bytesize" ];
```

(Add `pythonImportsCheckHook` to `nativeBuildInputs`)
