From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Thu, 08 Aug 2024 15:41:45 +0000
Message-ID: <319420.c2276136395@nixpkgs.nixlore.dev>
In-Reply-To: <319420@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#issuecomment-2276136395
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mkdir -m 0755 -p /usr/bin` fails here:
> 
> > mkdir: cannot create directory '/usr': Permission denied
> 
> If this actually works on your system, please add a test demonstrating that.

Running nix-shell in a folder containing the following files seems to work fine for me

`./shell.nix`
```nix
{ pkgs ? import (fetchTarball {
    name = "nixpkgs-24.05";
    url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/24.05.tar.gz";
    sha256 = "sha256:1lr1h35prqkd1mkmzriwlpvxcb34kmhc9dnr48gkm8hh089hifmx";
  }) {}
}:
let
  usrBinEnv = pkgs.makeSetupHook { name = "create-usr-bin-env"; } (pkgs.writeText "create-usr-bin-env.sh" ''
    mkdir -m 0755 -p /usr/bin
    ln -sfn "${pkgs.coreutils}/bin/env" /usr/bin/env
  '');
  sayhello = pkgs.runCommand "sayhello" { nativeBuildInputs = [ usrBinEnv ]; } ''
    mkdir -p $out && cd $out
    ${./makesayhello.sh}
  '';
in
pkgs.mkShell {
  buildInputs = [ sayhello ];
  shellHook = ''sayhello'';
}
```

`./makesayhello.sh`
```sh
#!/usr/bin/env bash
mkdir -p bin
echo 'echo "Hello world"' > bin/sayhello
chmod +x bin/sayhello
```
