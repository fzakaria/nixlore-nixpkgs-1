From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xdg-utils (aarch64-linux cross)
Date: Wed, 27 Mar 2024 03:55:57 +0000
Message-ID: <292393.c2021877222@nixpkgs.nixlore.dev>
In-Reply-To: <292393@nixpkgs.nixlore.dev>
References: <292393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292393#issuecomment-2021877222
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abathur:

With https://github.com/NixOS/nixpkgs/pull/298515 and https://github.com/NixOS/nixpkgs/pull/298001, I am still seeing issues with cross compiling `xdg-utils`:
```
Running phase: fixupPhase
[resholve context] : invoking resholve with PWD=/nix/store/b4dz07ykwb1vhvrpmwsn8q77rwvn4hg1-xdg-utils-aarch64-unknown-linux-gnu-1.2.1
[resholve context] RESHOLVE_LORE=/nix/store/1qz3ic8lv3sfdn42mdb99rsby6mma2ws-more-binlore
[resholve context] RESHOLVE_EXECER=cannot:/nix/store/icwsjb8xj0l6xaqiar55chysha6f0q8c-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18/bin/xdg-user-dir
[resholve context] RESHOLVE_FAKE='external:'\''explorer.exe'\'';'\''gnome-default-applications-properties'\'';'\''kde-config'\'';'\''xprop'\'';'\''gconftool-2'\'''
[resholve context] RESHOLVE_INPUTS=/nix/store/11l9nr6di5dl98kncc128dq1c45dq4ha-dbus-aarch64-unknown-linux-gnu-1.14.10/bin:/nix/store/r1i320xwdhd7mkj38xhzakfir5nb1fda-coreutils-aarch64-unknown-linux-gnu-9.4/bin:/nix/store/vyw8s4fljapy9gklsgxlgsjxj5dsgfd1-gnugrep-aarch64-unknown-linux-gnu-3.11/bin:/nix/store/clmi4bhi11gs0qhikn26d8xm32dgbjm1-gnused-aarch64-unknown-linux-gnu-4.9/bin:/nix/store/icwsjb8xj0l6xaqiar55chysha6f0q8c-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18/bin
[resholve context] RESHOLVE_INTERPRETER=/nix/store/xhz88dqwv29wkn3xnyin6qsh2lk48yd6-bash-aarch64-unknown-linux-gnu-5.2p26/bin/bash
[resholve context] RESHOLVE_KEEP='$KDE_SESSION_VERSION'
[resholve context] RESHOLVE_PROLOGUE=/nix/store/y5xn5jmgjkcj4ilswshxrfga21as2mj1-xdg-utils-prologue
[resholve context] /nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/resholve --overwrite bin/xdg-desktop-icon
                  eval 'cp "$desktop_file" "$x/$basefile"'$xdg_redirect_output
                       ^
/nix/store/b4dz07ykwb1vhvrpmwsn8q77rwvn4hg1-xdg-utils-aarch64-unknown-linux-gnu-1.2.1/bin/xdg-desktop-icon:781: FEEDBACK WANTED: Letting quoted 'eval' through for now.

https://github.com/abathur/resholve/issues/2
Traceback (most recent call last):
  File "/nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/.resholve-wrapped", line 4788, in <module>
    sys.exit(punshow())
  File "/nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/.resholve-wrapped", line 956, in punshow
    script_path, resolved_scripts[script_path], args.overwrite
  File "/nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/.resholve-wrapped", line 755, in write_resolved_script
    resolved.write_to(script_path)
  File "/nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/.resholve-wrapped", line 4540, in write_to
    self.render(to=f)
  File "/nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/.resholve-wrapped", line 4563, in render
    first_span = find_earliest_spid(self.root)
  File "/nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/.resholve-wrapped", line 1028, in find_earliest_spid
    sub_spid = find_earliest_spid(node.children[0])
  File "/nix/store/g38al94ja8ks618x38why24zq68b265i-resholve-0.10.1/bin/.resholve-wrapped", line 1023, in find_earliest_spid
    node_spid = node.keyword.span_id
AttributeError: 'NoneType' object has no attribute 'span_id'
/nix/store/df7g7q44kv8hv1n7nycigv4255n5whwy-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
