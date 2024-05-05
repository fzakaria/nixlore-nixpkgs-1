From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewalld broken due to nftables
Date: Sun, 05 May 2024 11:36:46 +0000
Message-ID: <293778.c2094770757@nixpkgs.nixlore.dev>
In-Reply-To: <293778@nixpkgs.nixlore.dev>
References: <293778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293778#issuecomment-2094770757
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firewalld 2.1.2 seems to depend on python nftables 1.0.9 now, but fails to build:
```
error: builder for '/nix/store/0zyqqxj730k4cc0hpzppbz2hsxs92hvh-python3.11-nftables-1.0.9.drv' failed with exit code 1;
       last 10 log lines:
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gppnhpfzmz12f61v729b5x5shj09ja8r-nftables-1.0.9.tar.xz
       > source root is nftables-1.0.9/py
       > setting SOURCE_DATE_EPOCH to timestamp 1697710722 of file nftables-1.0.9/py/Makefile.in
       > Running phase: patchPhase
       > substitute(): ERROR: file 'py/src/nftables.py' does not exist
       > /nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/0zyqqxj730k4cc0hpzppbz2hsxs92hvh-python3.11-nftables-1.0.9.drv'.
error: 1 dependencies of derivation '/nix/store/fkc0rn7gw3dskapvmr3a5iyhbchc8i7s-python3-3.11.9-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pjpp1ynfpslv368syghw1kfzw2bd6qm9-firewalld-2.1.2.drv' failed to build
[...]
```
