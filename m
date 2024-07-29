From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: fix executable name
Date: Mon, 29 Jul 2024 10:35:20 +0000
Message-ID: <329929.rc1694990200@nixpkgs.nixlore.dev>
In-Reply-To: <329929.rc1694970297@nixpkgs.nixlore.dev>
References: <329929@nixpkgs.nixlore.dev> <329929.rc1694970297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329929#discussion_r1694990200
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix b/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix
> @@ -60,6 +60,15 @@ buildGoModule rec {
> [...]
> +  # Currently there seems to be no way to add the ouput parameter to 'go build' to set
> +  # the binary name.
> +  installPhase = ''
> +    runHook preInstall
> +    ln -s sessionmanagerplugin-main $out/bin/session-manager-plugin
> +    runHook postInstall
> +  '';
> +

Even better

```
    postBuild = ''
      mv $GOPATH/bin/sessionmanagerplugin-main $GOPATH/bin/${meta.mainProgram}
    '';
    preCheck = ''
      if ! [[ $($GOPATH/bin/${meta.mainProgram} --version) = ${lib.escapeShellArg version} ]]; then
        echo 'wrong version'
        exit 1
      fi
    '';
```
