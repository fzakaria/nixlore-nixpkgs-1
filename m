From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: fix build on Linux
Date: Fri, 15 Nov 2024 02:47:12 +0000
Message-ID: <356050.rc1843122193@nixpkgs.nixlore.dev>
In-Reply-To: <356050.patch.179d274b6e8a@nixpkgs.nixlore.dev>
References: <356050@nixpkgs.nixlore.dev> <356050.patch.179d274b6e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356050#discussion_r1843122193
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -39,10 +39,19 @@ buildGoModule rec {
> [...]
> +    make "VERSION=v${version}" "CC=${stdenv.cc.targetPrefix}cc" binaries
>      runHook postBuild
>    '';
>  
> +  preCheck =
> +    if stdenv.hostPlatform.isLinux then
> +      ''
> +        # Workaround for: could not create "/homeless-shelter/.lima/_config" directory: mkdir /homeless-shelter: permission denied

I couldn't reproduce this exact failure, but I can confirm that LIMA_HOME has to be set to generate completion files, otherwise the build fails as:

```
FATA[0000] no such file or directory                    
FATA[0000] no such file or directory                    
FATA[0000] no such file or directory                    
installShellCompletion: installed shell completion file `/nix/store/anvbywrxhwdb92q6gv1x27za5n1yax83-lima-1.0.1/share/bash-completion/completions/limactl.bash' does not exist or has zero size
```
