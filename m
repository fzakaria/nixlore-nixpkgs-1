From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Mon, 24 Jun 2024 14:47:34 +0000
Message-ID: <269042.rc1651170954@nixpkgs.nixlore.dev>
In-Reply-To: <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev> <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1651170954
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace subprojects/muon/include/compilers.h \
> +      --replace-fail 'compiler_language new' 'compiler_language new_'
> +
> +    patchShebangs src/libtypenamespace
> +  '';
> +
> +  meta = with lib; {

```suggestion
  '';
  
  passthru = {
    updateScript = nix-update-script { };
    tests.version = testers.testVersion { package = mesonlsp; };
  };

  meta = with lib; {
```
