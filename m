From: "ComputeDragon" <ComputeDragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s3backer: build with nbd support
Date: Fri, 11 Apr 2025 13:02:20 +0000
Message-ID: <397936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397936
X-GitHub-Login: ComputeDragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying out s3backer and found that it is not built with nbd
```
s3backer --nbd
s3backer: invalid flag "--nbd": s3backer was not built with NBD support	
```
I went and added `nbdkit` and `nbd` as buildInputs, but I am stumped on how to modify this step to fit the nix way
```
       >  /nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash ./libtool   --mode=install /nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin/install -c   nbdkit-s3backer-plugin.la '/nix/store/ddik1aphrlh58vd2v06w22ij0ab9zms8-nbdkit-1.42.1/lib/nbdkit/plugins'
       > libtool: install: /nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin/install -c .libs/nbdkit-s3backer-plugin.so /nix/store/ddik1aphrlh58vd2v06w22ij0ab9zms8-nbdkit-1.42.1/lib/nbdkit/plugins/nbdkit-s3backer-plugin.so
       > install: cannot create regular file '/nix/store/ddik1aphrlh58vd2v06w22ij0ab9zms8-nbdkit-1.42.1/lib/nbdkit/plugins/nbdkit-s3backer-plugin.so': Permission denied
       > make[1]: *** [Makefile:693: install-nbdpluginLTLIBRARIES] Error 1	
```
Glancing this issue https://github.com/archiecobbs/s3backer/issues/194 , it seems copying the .so file is the intended upstream method of installing nbd plugin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397936
