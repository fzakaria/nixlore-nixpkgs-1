From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msecli: init at 10.01.012024.00
Date: Fri, 23 Aug 2024 18:45:37 +0000
Message-ID: <328352.rc1729386188@nixpkgs.nixlore.dev>
In-Reply-To: <328352.patch.a284d741a62a@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev> <328352.patch.a284d741a62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352#discussion_r1729386188
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook prebuild
> +
> +    # ignore the exit code as the installer
> +    # fails at optional steps due to read only FHS
> +    ${buildEnv}/bin/${buildEnv.name} -c "./${src.name} --mode unattended --prefix bin || true"

```suggestion
    ${buildEnv}/bin/${buildEnv.name} -c "./${src.name} --mode unattended --prefix $out || true"
```
Can we send this directly to $out and skip the installPhase?
