From: "jphetphoumy" <jphetphoumy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vagrant on nix wsl
Date: Sat, 12 Oct 2024 15:55:15 +0000
Message-ID: <348108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348108
X-GitHub-Login: jphetphoumy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `vagrant` on nix wsl

### Build log
```
error: builder for '/nix/store/i008yjzrkwc7zfmg0r5rssvsmdl8zvyk-vagrant-2.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: installCheckPhase
       > Vagrant failed to initialize at a very early stage:
       >
       > Vagrant is unable to use the VirtualBox provider from the Windows Subsystem for
       > Linux without access to the Windows environment. Enabling this access must be
       > done with caution and an understanding of the implications. For more information
       > on enabling Windows access and using VirtualBox from the Windows Subsystem for
       > Linux, please refer to the Vagrant documentation:
       >
       >   https://www.vagrantup.com/docs/other/wsl.html
       For full logs, run 'nix log /nix/store/i008yjzrkwc7zfmg0r5rssvsmdl8zvyk-vagrant-2.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/d2xgla5xiaz4i417whh0vyla22q7sghy-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4fygbdz6hrnpwd60gwh5jg9ang97y9c7-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wfyalcspy4xaz2l0a611lbhgm3sqvgg7-unit-home-manager-jphetphoumy.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/43hkajp6ykxzvcdabzd50b37kk1fn3wg-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7w1pcicvgjzjg1fh23zbjijbrbpsaw95-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/05l062r0c4khbd4sl1rwywqi2n7682jx-nixos-system-nixos-24.11.20240828.71e91c4.drv' failed to build
```
### Additional context

I've been trying to use vagrant on nix wsl with Windows. To make vagrant work with wsl the following variable need to be set to allow vagrant in a wsl context :
```bash
export VAGRANT_WSL_ENABLE_WINDOWS_ACCESS="1"
```
Using the following overlay, I managed to pass the VAGRANT_WSL_ENABLE_WINDOWS_ACCESS to vagrant :
```nix
self: super: {
  vagrant = super.vagrant.overrideAttrs (oldAttrs: rec {
    doInstallCheck = true;
    postInstall = oldAttrs.postInstall +
    ''
    wrapProgram "$out/bin/vagrant" \
    --set VAGRANT_WSL_ENABLE_WINDOWS_ACCESS 1
    '';
  });
}
```
The following error appear while doing doInstallCheck :
```
error: builder for '/nix/store/2xr2lwxzhg58y5nvajb57fc4x1dbd3k7-vagrant-2.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/xdj5rmdphn567v596xjkdir27hav6jc2-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash"
       > /nix/store/xdj5rmdphn567v596xjkdir27hav6jc2-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/bin/vagrant: interpreter directive changed from "#!/usr/bin/env ruby" to "/nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/bin/ruby"
       > stripping (with command strip and flags -S -p) in  /nix/store/xdj5rmdphn567v596xjkdir27hav6jc2-vagrant-2.4.1/lib /nix/store/xdj5rmdphn567v596xjkdir27hav6jc2-vagrant-2.4.1/bin
       > rewriting symlink /nix/store/xdj5rmdphn567v596xjkdir27hav6jc2-vagrant-2.4.1/nix-support/gem-meta/spec to be relative to /nix/store/xdj5rmdphn567v596xjkdir27hav6jc2-vagrant-2.4.1
       > Running phase: installCheckPhase
       > Vagrant failed to initialize at a very early stage:
       >
       > The executable 'cmd.exe' Vagrant is trying to run was not
       > found in the PATH variable. This is an error. Please verify
       > this software is installed and on the path.
       For full logs, run 'nix log /nix/store/2xr2lwxzhg58y5nvajb57fc4x1dbd3k7-vagrant-2.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/mgw8bv9a30h0hyknvkql3i2mkldd8kr6-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wzy6bz84gggjr17sacqq40jmik7krcrq-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/li3ric20axaxmnbk57lykw3j0j05r3c5-unit-home-manager-jphetphoumy.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zsr52nn1fpx43fh2p7qcfxfbly9sqx0j-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zb8awm8msiyv387lg0cdanj9fyzv59i8-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ykx9mag6vx3q1hpijh6a3llzz1ggm9qj-nixos-system-nixos-24.11.20240828.71e91c4.drv' failed to build
```
I changed the overlay to bypass the install check and tried to run vagrant but I had the following error :
```
/nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/tempfile.rb:141:in `initialize': Read-only file system @ rb_sysopen - /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/vagrant-plugins/plugins.json20241012-74542-au41e5 (Errno::EROFS)
        from /nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/tempfile.rb:141:in `open'
        from /nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/tempfile.rb:141:in `block in initialize'
        from /nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/tmpdir.rb:144:in `create'
        from /nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/tempfile.rb:139:in `initialize'
        from /nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/tempfile.rb:313:in `new'
        from /nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/tempfile.rb:313:in `open'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant/plugin/state_file.rb:121:in `save!'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant/plugin/state_file.rb:152:in `upgrade_v0!'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant/plugin/state_file.rb:30:in `initialize'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant/plugin/manager.rb:44:in `new'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant/plugin/manager.rb:44:in `initialize'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant/plugin/manager.rb:30:in `new'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant/plugin/manager.rb:30:in `instance'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/plugins/guests/alpine/plugin.rb:53:in `check_community_plugin'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/plugins/guests/alpine/plugin.rb:66:in `<class:Plugin>'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/plugins/guests/alpine/plugin.rb:8:in `<module:GuestAlpine>'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/plugins/guests/alpine/plugin.rb:7:in `<module:VagrantPlugins>'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/plugins/guests/alpine/plugin.rb:6:in `<top (required)>'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant.rb:357:in `load'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant.rb:357:in `block in <top (required)>'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant.rb:374:in `each'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant.rb:374:in `block in <top (required)>'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant.rb:366:in `each'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/lib/vagrant.rb:366:in `<top (required)>'
        from <internal:/nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
        from <internal:/nix/store/p9nrx4z5ikn5qc1vz4vc34lyccc7jmkx-ruby-3.1.6/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:136:in `require'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/lib/ruby/gems/3.1.0/gems/vagrant-2.4.1/bin/vagrant:88:in `<top (required)>'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/bin/.vagrant-wrapped:18:in `load'
        from /nix/store/5qfqpp9npp3ipl31i8xzq1pyjabp768q-vagrant-2.4.1/bin/.vagrant-wrapped:18:in `<main>'
```
vagrant try to write to plugin.json but it's in the nix store and read-only ( if I understand this correctly )

I managed to make vagrant work doing the following :

1. Override postPatch to let vagrant write to ~/.vagrant.d/plugin.json
2. Looking at plugin.json the content was : `{"version":"1","installed":{}}`
3. Override postInstall with :
```nix
self: super: {
  vagrant = super.vagrant.overrideAttrs (oldAttrs: rec {
    doInstallCheck = false;
    postInstall = oldAttrs.postInstall +
    ''
    echo '{"version":"1","installed":{}}' > "$out/vagrant-plugins/plugins.json"
    wrapProgram "$out/bin/vagrant" \
    --set VAGRANT_WSL_ENABLE_WINDOWS_ACCESS 1 \
    --prefix PATH ':' "/mnt/c/Windows/system32/"
    '';
  });
}
```
4. Build vagrant with the overlay

With the overlay, vagrant work on windows wsl

### Notify maintainers

@tylerjl

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348108
