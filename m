From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msecli: init at 10.01.012024.00
Date: Fri, 23 Aug 2024 14:23:12 +0000
Message-ID: <328352.rc1729063289@nixpkgs.nixlore.dev>
In-Reply-To: <328352.patch.a284d741a62a@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev> <328352.patch.a284d741a62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352#discussion_r1729063289
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    # fails at optional steps due to read only FHS
> +    ${unpackEnv}/bin/${unpackEnv.name} -c "./${src.name} --mode unattended --prefix bin || true"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -v bin/msecli $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    cp -v bin/msecli $out/bin
    
    runHook postInstall
  '';
```
Ditto for `unpackPhase`.
