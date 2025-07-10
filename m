From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: ignores uncomitted changes - different behavior from non-ng
Date: Thu, 10 Jul 2025 11:59:33 +0000
Message-ID: <424014.c3057149362@nixpkgs.nixlore.dev>
In-Reply-To: <424014@nixpkgs.nixlore.dev>
References: <424014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424014#issuecomment-3057149362
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime:
> 
> ```shell
> [confus@janix] …/update_to_25.05/machines/jenkins-cgf [ update_to_25.05][!?][⏱ 35s]
> 󰜴 git diff
> diff --git a/machines/jenkins-cgf/jenkins-cgf.nix b/machines/jenkins-cgf/jenkins-cgf.nix
> index 3f38033..dc81708 100644
> --- a/machines/jenkins-cgf/jenkins-cgf.nix
> +++ b/machines/jenkins-cgf/jenkins-cgf.nix
> @@ -135,7 +135,7 @@ in
>    services.nginx = {
> 
> -    enable = true;
> +    enable = true
>      # increased client_max_body_size because crash-analyze-windbg uploads files that are bigger than default (10m)
>      clientMaxBodySize = "2048m";
>      recommendedGzipSettings = true;
> 
> [confus@janix] …/update_to_25.05/machines/jenkins-cgf [ update_to_25.05][!?]
> 󰜴 nixos-rebuild build-vm --flake '../..#jenkins-cgf' --builders '' --debug
> building the system configuration...
> debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/confus/devel/cuda/qanix/worktrees/update_to_25.05#nixosConfigurations."jenkins-cgf".config.system.build.vm', '--builders', ''], kwargs={'stdout': -1, 'stderr': None}, extra_env=None
> trace: WARNING:jenknix: alloy disabled due to performance issues
> trace: INFO: using letsencrypt staging server: 'https://acme-staging-v02.api.letsencrypt.org/directory', since in devvm
> trace: Note: SECRETDATA must be set to '$PWD/secrets' for the qemu-vm start script
> debug: nixos_rebuild.process: captured output with stdout='/nix/store/v5c2nigsjjdqcfj5ml1ccvgnd4icrpmd-nixos-vm\n', stderr=None
> Done. The virtual machine can be started by running /nix/store/v5c2nigsjjdqcfj5ml1ccvgnd4icrpmd-nixos-vm/bin/run-jenkins-cgf-vm
> ```
> 
> As you can see, I have an uncommitted syntax error in the file and nixos-rebuild doesn't care.
> 
> Where this is the `nixos-rebuild` in question:
> 
> ```shell
> [confus@janix] …/update_to_25.05/machines/jenkins-cgf [ update_to_25.05][!?][⏱ 1m56s]
> 󰜴 which nixos-rebuild
> /run/current-system/sw/bin/nixos-rebuild
> 
> [confus@janix] …/update_to_25.05/machines/jenkins-cgf [ update_to_25.05][!?]
> 󰜴 cat /run/current-system/sw/bin/nixos-rebuild
> #! /nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash -e
> PATH=${PATH:+':'$PATH':'}
> PATH=${PATH/':''/nix/store/0g0h3gbbybal9l6nkyr9r8pz0hngkmda-nix-2.28.3/bin'':'/':'}
> PATH='/nix/store/0g0h3gbbybal9l6nkyr9r8pz0hngkmda-nix-2.28.3/bin'$PATH
> PATH=${PATH#':'}
> PATH=${PATH%':'}
> export PATH
> PATH=${PATH:+':'$PATH':'}
> PATH=${PATH/':''/nix/store/ykzn83jksvqams18pn05z8n459k1pmc7-nixos-rebuild-ng-0.0.0/bin'':'/':'}
> PATH='/nix/store/ykzn83jksvqams18pn05z8n459k1pmc7-nixos-rebuild-ng-0.0.0/bin'$PATH
> PATH=${PATH#':'}
> PATH=${PATH%':'}
> export PATH
> PATH=${PATH:+':'$PATH':'}
> PATH=${PATH/':''/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin'':'/':'}
> PATH='/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin'$PATH
> PATH=${PATH#':'}
> PATH=${PATH%':'}
> export PATH
> export PYTHONNOUSERSITE='true'
> exec -a "$0" "/nix/store/ykzn83jksvqams18pn05z8n459k1pmc7-nixos-rebuild-ng-0.0.0/bin/.nixos-rebuild-wrapped"  "$@" 
> 
> [confus@janix] …/update_to_25.05/machines/jenkins-cgf [ update_to_25.05][!?]
> 󰜴 cat /nix/store/ykzn83jksvqams18pn05z8n459k1pmc7-nixos-rebuild-ng-0.0.0/bin/.nixos-rebuild-wrapped
> #!/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/bin/python3.12
> # -*- coding: utf-8 -*-
> import sys;import site;import functools;sys.argv[0] = '/nix/store/ykzn83jksvqams18pn05z8n459k1pmc7-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/ykzn83jksvqams18pn05z8n459k1pmc7-nixos-rebuild-ng-0.0.0/lib/python3.12/site-packages'], site._init_pathinfo());
> import re
> import sys
> from nixos_rebuild import main
> if __name__ == "__main__":
>     sys.argv[0] = re.sub(r"(-script\.pyw|\.exe)?$", "", sys.argv[0])
>     sys.exit(main())
> ```

Thanks, this seems like another issue caused by  #375493. But since we already reverted the behavior in #422971 it is very likely this is fixed already.

If you want to test can you switch to master and check?
