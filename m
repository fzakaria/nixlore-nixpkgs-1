From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sat, 15 Jun 2024 18:20:03 +0000
Message-ID: <316731.rc1641345982@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1641263954@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1641263954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1641345982
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  doCheck = false;
> +
> +  postInstall = ''
> +    makeWrapper ${coreutils}/bin/coreutils $out/bin/coreutils
> +    makeWrapper ${kubectl}/bin/kubectl $out/bin/kubectl
> +    makeWrapper ${eksctl}/bin/eksctl $out/bin/eksctl
> +    makeWrapper ${kind}/bin/kind $out/bin/kind
> +    makeWrapper ${k3sup}/bin/k3sup $out/bin/k3sup

Hello @h7x4 i tried your code inside the package.nix and it ended with an error:

```nix
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./.
Running phase: installPhase
dirname: unrecognized option '--set'
Try 'dirname --help' for more information.
mkdir: cannot create directory '': No such file or directory
/nix/store/1bmd2z777d232v0ikizk1h46vq881q0k-make-shell-wrapper-hook/nix-support/setup-hook: line 131: pop_var_context: head of shell_variables not a function context
build failed in installPhase with exit code 1
```

it seems that the makeWrapper command is missing something. Can you help me with that?
