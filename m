From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Sun, 28 Apr 2024 16:32:13 +0000
Message-ID: <298641.c2081542380@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2081542380
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also proposal: add `python.package` option to the service instead of using `pkgs.python3`: https://github.com/NixOS/nixpkgs/blob/f94fc9012a4791afb320e5758d0b8f566d412177/nixos/modules/services/monitoring/netdata.nix#L246

I am now using this service as drop-in replacement like this:
```nix
  disabledModules = [ "services/monitoring/netdata.nix" ];
  imports = [ "${inputs.nixpkgs-netdata-45}/nixos/modules/services/monitoring/netdata.nix" ];
```
and if I enable the option `python.recommendedPythonPackages` it fails to build with 
```
       error: attribute 'netdata-pandas' missing

       at /nix/store/2gf6w16qjmr1hhwy1x0ln2h98cj9cvqb-source/nixos/modules/services/monitoring/netdata.nix:219:7:

          218|       ps.python-ldap
          219|       ps.netdata-pandas
             |       ^
          220|       ps.changefinder
```

I assume because it tries to get the package from my global `pkgs` which is set to `nixos-23.11`.
With an option, I could overwrite to use the python package from this branch too. 

I can work on it, let me know what you think.
