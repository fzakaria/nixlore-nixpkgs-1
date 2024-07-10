From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-cli: init at 0-unstable-2024-02-24
Date: Wed, 10 Jul 2024 14:42:14 +0000
Message-ID: <326131.rc1672423383@nixpkgs.nixlore.dev>
In-Reply-To: <326131.patch.63f25148f477@nixpkgs.nixlore.dev>
References: <326131@nixpkgs.nixlore.dev> <326131.patch.63f25148f477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326131#discussion_r1672423383
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp lldap-cli $out/bin/
> +    wrapProgram $out/bin/lldap-cli \
> +      --prefix PATH : ${lib.makeBinPath [ bash coreutils gnugrep gnused jq curl ]}
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue #292468
