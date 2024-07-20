From: "djhworld" <djhworld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Sat, 20 Jul 2024 18:26:54 +0000
Message-ID: <309623.c2241253603@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-2241253603
X-GitHub-Login: djhworld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting the same error
```
these 3 derivations will be built:
  /nix/store/f71131zbzdqpikc6dhh5xbm6458n0azh-nss-cacert-3.101.drv
  /nix/store/sdags71jg8s7jvg8ybxlqyiazj0vah9z-etc.drv
  /nix/store/waaicmdsid9iawcc6jlcvwz517f6232p-nixos-system-vm-24.05.2933.c716603a63ac.drv
building '/nix/store/f71131zbzdqpikc6dhh5xbm6458n0azh-nss-cacert-3.101.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/8pp6bp787l1782b3xlrpqkcnjvz4xnkq-nss-cacert-certdata-3.101
source root is nss-cacert-certdata-3.101
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Traceback (most recent call last):
  File "/nix/store/ah6lbm3vjyplbipiff4p5z5lyymswkkv-python3.11-buildcatrust-0.3.0/bin/.buildcatrust-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ah6lbm3vjyplbipiff4p5z5lyymswkkv-python3.11-buildcatrust-0.3.0/lib/python3.11/site-packages/buildcatrust/cli.py", line 243, in main
    sys.exit(cli_main(sys.argv[1:]) or 0)
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ah6lbm3vjyplbipiff4p5z5lyymswkkv-python3.11-buildcatrust-0.3.0/lib/python3.11/site-packages/buildcatrust/cli.py", line 182, in cli_main
    raise FileNotFoundError(f"Bundle not found: {bundle_path}")
FileNotFoundError: Bundle not found: /etc/nixos/files/pki/rootCA.crt
```
even though the file exists
```
$ sudo ls -lsa /etc/nixos/files/pki/
total 12
4 drwxr-xr-x 2 root root 4096 Jul 20 19:04 .
4 drwxr-xr-x 4 root root 4096 Jul 20 19:17 ..
4 -rw------- 1 root root 1842 Jul 20 19:04 rootCA.crt
```
configuration:
```
  security.pki = {
    certificateFiles = [
	"/etc/nixos/files/pki/rootCA.crt"
    ];
  };
```
