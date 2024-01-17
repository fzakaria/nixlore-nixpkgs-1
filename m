From: "exploitoverload" <exploitoverload@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 17 Jan 2024 11:53:13 +0000
Message-ID: <279879.c1895653965@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1895653965
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @thiagokokada !
I just ran a nixpkgs-review and got two errors. One in nix build and the other when running the tool itself. The error in nix build is found when compiling crackmapexec.
```
error: builder for '/nix/store/j72ppqdkbaa7ny5zvln69yv9vbvi06n9-crackmapexec-5.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/crackmapexec-5.4.0...OK
       > Repacking wheel as ./crackmapexec-5.4.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for crackmapexec-5.4.0-py3-none-any.whl
       >   - neo4j not satisfied by version 5.16.dev0
       For full logs, run 'nix log /nix/store/j72ppqdkbaa7ny5zvln69yv9vbvi06n9-crackmapexec-5.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/7b06w3ldjcnqny98v6zbzfmwlr3pzf4q-review-shell.drv' failed to build
```
It seems to be a similar dependency error as dploot or pywerview, this time with neo4j.

The other error is when running nxc with smb or ssh does not find the module impacket.dcerpc.v5.gkdi:
```
Traceback (most recent call last):
  File "/nix/store/66fi4py61wqr9zxhbvb94qjfmb7q6caw-netexec-1.1.0-unstable-2024-01-15/bin/.nxc-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/66fi4py61wqr9zxhbvb94qjfmb7q6caw-netexec-1.1.0-unstable-2024-01-15/lib/python3.11/site-packages/nxc/netexec.py", line 152, in main
    protocol_object = getattr(p_loader.load_protocol(protocol_path), args.protocol)
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/66fi4py61wqr9zxhbvb94qjfmb7q6caw-netexec-1.1.0-unstable-2024-01-15/lib/python3.11/site-packages/nxc/loaders/protocolloader.py", line 16, in load_protocol
    loader.exec_module(protocol)
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/66fi4py61wqr9zxhbvb94qjfmb7q6caw-netexec-1.1.0-unstable-2024-01-15/lib/python3.11/site-packages/nxc/protocols/ssh.py", line 9, in <module>
    from nxc.connection import connection, highlight
  File "/nix/store/66fi4py61wqr9zxhbvb94qjfmb7q6caw-netexec-1.1.0-unstable-2024-01-15/lib/python3.11/site-packages/nxc/connection.py", line 13, in <module>
    from nxc.protocols.ldap.laps import laps_search
  File "/nix/store/66fi4py61wqr9zxhbvb94qjfmb7q6caw-netexec-1.1.0-unstable-2024-01-15/lib/python3.11/site-packages/nxc/protocols/ldap/laps.py", line 11, in <module>
    from impacket.dcerpc.v5.gkdi import MSRPC_UUID_GKDI, GkdiGetKey, GroupKeyEnvelope
ModuleNotFoundError: No module named 'impacket.dcerpc.v5.gkdi'
```
In this other case, the truth is that I don't know why it doesn't detect the module if it is present in impacket.
