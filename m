From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 05 Sep 2025 16:13:47 +0000
Message-ID: <414394.r3189977706@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#pullrequestreview-3189977706
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing in a VM.

Sorry it took so long to get to this.
```
Traceback (most recent call last):
  File "/nix/store/5cfqsk2l48nfbp89v64rghwyknv351gf-refind-install.py", line 344, in <module>
    main()
    ~~~~^^
  File "/nix/store/5cfqsk2l48nfbp89v64rghwyknv351gf-refind-install.py", line 333, in main
    install_bootloader()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/5cfqsk2l48nfbp89v64rghwyknv351gf-refind-install.py", line 288, in install_bootloader
    efibootmgr_output = subprocess.check_output([efibootmgr], stderr=subprocess.STDOUT, universal_newlines=True)
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['/nix/store/8317m5ba4ic7da1dl03x1c8chf8qw9fj-efibootmgr-18/bin/efibootmgr']' returned non-zero exit status 2.
Failed to install bootloader
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/wrbf0gygq5kn5cs1xkfs4kzz63rgl9n3-nixos-system-nixos-25.11.20250905.b695dfc/bin/switch-to-configuration boot' returned non-zero exit status 1.
```
