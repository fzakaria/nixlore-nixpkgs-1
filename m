From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: jupyter doc & API discussion
Date: Sat, 02 Dec 2023 14:36:19 +0000
Message-ID: <269331.c1837162835@nixpkgs.nixlore.dev>
In-Reply-To: <269331@nixpkgs.nixlore.dev>
References: <269331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269331#issuecomment-1837162835
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and my previous setup listing python packages would work with jupyter-console but not jupyter-notebook because it hit https://github.com/NixOS/nixpkgs/issues/255923 aka my shell had a plain python that couldn't find the files expected by notebook.
So I had to create a python environment as done in the PR:
```
                # I need an env else I hit https://github.com/NixOS/nixpkgs/issues/255923, aka
                # the main python can't find notebook files.
                pyEnv = pkgs.python3.withPackages(ps: [
                  ps.notebook
                  ps.jupyter-console
                ]);
```
but this would in turn break because the (other) python environment used as my python kernel was missing `               ipykernel` and thus triggered
```
                #  the kernel launches -m ipykernel_launcher so if you dont add it 
                # you get /nix/store/r4rwxai2g45i3ax51ic7k6flsvhg3yz3-python3-3.11.6-env/bin/python3.11: No module named ipykernel_launcher
```
.
so I end  up with this flake that works with jupyter-console and jupyter-notebook with both a python and haskell kernels: https://gist.github.com/teto/4d12998d734f982e27f48d8bb001c8ae 

There is no reason it should be this complex except manpower. Now we have a taskforce let's make jupyter+nix enjoyable !
