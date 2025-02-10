From: "vncsb" <vncsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: 1.1.0-unstable-2024-01-15 -> 1.3.0
Date: Mon, 10 Feb 2025 20:21:44 +0000
Message-ID: <371296.c2649149159@nixpkgs.nixlore.dev>
In-Reply-To: <371296@nixpkgs.nixlore.dev>
References: <371296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371296#issuecomment-2649149159
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @fabaff ! Sorry for taking so long to look at this!

I was trying these changes out and got this error when using the smb command with an ip (this was also reported for me via email):
```
[nix-shell:~/repos/nixpkgs]$ nxc --version
1.3.0 - NeedForSpeed -

[nix-shell:~/repos/nixpkgs]$ nxc smb 127.0.0.1
Traceback (most recent call last):
  File "/nix/store/q16mxrliiav9wrm0mxy1kvxzryg2niw5-netexec-1.3.0/bin/.nxc-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/q16mxrliiav9wrm0mxy1kvxzryg2niw5-netexec-1.3.0/lib/python3.12/site-packages/nxc/netexec.py", line 143, in main
    protocol_object = getattr(p_loader.load_protocol(protocol_path), args.protocol)
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/q16mxrliiav9wrm0mxy1kvxzryg2niw5-netexec-1.3.0/lib/python3.12/site-packages/nxc/loaders/protocolloader.py", line 16, in load_protocol
    loader.exec_module(protocol)
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/q16mxrliiav9wrm0mxy1kvxzryg2niw5-netexec-1.3.0/lib/python3.12/site-packages/nxc/protocols/smb.py", line 61, in <module>
    from pywerview.cli.helpers import get_localdisks, get_netsession, get_netgroupmember, get_netgroup, get_netcomputer, get_netloggedon, get_netlocalgroup
  File "/nix/store/n49g1y00hc6wipg3kkbk201hws1r11hn-python3.12-pywerview-0.7.2/lib/python3.12/site-packages/pywerview/cli/helpers.py", line 20, in <module>
    from pywerview.functions.net import NetRequester
  File "/nix/store/n49g1y00hc6wipg3kkbk201hws1r11hn-python3.12-pywerview-0.7.2/lib/python3.12/site-packages/pywerview/functions/net.py", line 29, in <module>
    from impacket.ldap.ldaptypes import LDAP_SERVER_SD_FLAGS, LDAP_SID, SR_SECURITY_DESCRIPTOR
ImportError: cannot import name 'LDAP_SERVER_SD_FLAGS' from 'impacket.ldap.ldaptypes' (/nix/store/nfh15d1qhk3mgrc6rfg343zlaal11hp3-python3.12-impacket-0.12.0.dev1-unstable-2023-11-30/lib/python3.12/site-packages/impacket/ldap/ldaptypes.py)
```
I believe this is due to the pennyw0rth/impacket fork override, apparently `netexec` does not use the fork anymore as changes have been merged into upstream, or at least does not use this `gkdi` branch. So this branch that we are overriding impacket with does not contains the `LDAP_SERVER_SD_FLAGS`. It is present in the pennyw0rth/impacket fork master branch, but i think we could use the upstream impacket repo from fortra.
We would also need to override the impacket version and build from the master as the latest release does not have the flags as well, see https://github.com/fortra/impacket/pull/1841

I will try and come up with a fix for it in another PR.
