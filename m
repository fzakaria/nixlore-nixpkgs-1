From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Thu, 22 May 2025 18:53:04 +0000
Message-ID: <409821.c2902247267@nixpkgs.nixlore.dev>
In-Reply-To: <409821@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#issuecomment-2902247267
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local build and binary run test
```
$ nix-build -A pkgs.warpgate
...
   Compiling sd-notify v0.4.5
   Compiling zstd v0.13.2
   Compiling warpgate-protocol-mysql v0.13.3 (/build/source/warpgate-protocol-mysql)
   Compiling warpgate v0.13.3 (/build/source/warpgate)
    Finished `release` profile [optimized] target(s) in 12m 20s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 12 minutes 21 seconds
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/x1fjpbic1q25wqd7wi6p1fy04gs1b7b0-warpgate-0.13.3
shrinking /nix/store/x1fjpbic1q25wqd7wi6p1fy04gs1b7b0-warpgate-0.13.3/bin/warpgate
checking for references to /build/ in /nix/store/x1fjpbic1q25wqd7wi6p1fy04gs1b7b0-warpgate-0.13.3...
patching script interpreter paths in /nix/store/x1fjpbic1q25wqd7wi6p1fy04gs1b7b0-warpgate-0.13.3
stripping (with command strip and flags -S -p) in  /nix/store/x1fjpbic1q25wqd7wi6p1fy04gs1b7b0-warpgate-0.13.3/bin
/nix/store/x1fjpbic1q25wqd7wi6p1fy04gs1b7b0-warpgate-0.13.3

$ ./result/bin/warpgate 
Usage: warpgate [OPTIONS] <COMMAND>

Commands:
  setup             Run first-time setup and generate a config file
  unattended-setup  Run first-time setup non-interactively
  client-keys       Show Warpgate's SSH client keys
  run               Run Warpgate
  check             Perform basic config checks
  test-target       Test the connection to a target host
  recover-access    Reset password and auth policy for a user
  help              Print this message or the help of the given subcommand(s)

Options:
  -c, --config <CONFIG>  [default: /etc/warpgate.yaml]
  -d, --debug...         
  -h, --help             Print help
  -V, --version          Print version

$ ./result/bin/warpgate -V
warpgate 0.13.3

$ ldd ./result/bin/warpgate 
        linux-vdso.so.1 (0x00007f383858f000)
        libgcc_s.so.1 => /nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib/libgcc_s.so.1 (0x00007f383855b000)
        libm.so.6 => /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libm.so.6 (0x00007f3836117000)
        libc.so.6 => /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6 (0x00007f3835e00000)
        /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f3838591000)

$ ./result/bin/warpgate --config ./warpgate/config.yaml unattended-setup --data-path ./warpgate --http-port 8888 --admin-password password123
02:45:17  INFO Welcome to Warpgate 0.13.3
02:45:17  INFO Let's do some basic setup first.
02:45:17  INFO The new config will be written in ./warpgate/config.yaml.
02:45:17  INFO * Paths can be either absolute or relative to /home/code-server/workspaces/nixpkgs/warpgate.
02:45:17  INFO Generated configuration:
sso_providers: []
recordings:
  enable: false
  path: /home/code-server/workspaces/nixpkgs/warpgate/recordings
external_host: null
database_url: sqlite:/home/code-server/workspaces/nixpkgs/warpgate/db
ssh:
  enable: false
  listen: '[::]:2222'
  external_port: null
  keys: /home/code-server/workspaces/nixpkgs/warpgate/ssh-keys
  host_key_verification: prompt
  inactivity_timeout: 5m
  keepalive_interval: null
http:
  enable: true
  listen: '[::]:8888'
  external_port: null
  certificate: /home/code-server/workspaces/nixpkgs/warpgate/tls.certificate.pem
  key: /home/code-server/workspaces/nixpkgs/warpgate/tls.key.pem
  trust_x_forwarded_headers: false
  session_max_age: 30m
  cookie_max_age: 1day
mysql:
  enable: false
  listen: '[::]:33306'
  external_port: null
  certificate: /home/code-server/workspaces/nixpkgs/warpgate/tls.certificate.pem
  key: /home/code-server/workspaces/nixpkgs/warpgate/tls.key.pem
postgres:
  enable: false
  listen: '[::]:55432'
  external_port: null
  certificate: /home/code-server/workspaces/nixpkgs/warpgate/tls.certificate.pem
  key: /home/code-server/workspaces/nixpkgs/warpgate/tls.key.pem
log:
  retention: 7days
  send_to: null
config_provider: database

02:45:17  INFO Saved into ./warpgate/config.yaml
02:45:17  INFO Using config: "./warpgate/config.yaml"
02:45:17  INFO Generating Ed25519 host key
02:45:17  INFO Generating RSA host key (this can take a bit)
02:45:20  INFO Generating Ed25519 client key
02:45:20  INFO Generating RSA client key (this can take a bit)
02:45:22  INFO Generating a TLS certificate
02:45:22  INFO 
02:45:22  INFO Admin user credentials:
02:45:22  INFO   * Username: admin
02:45:22  INFO   * Password: <your password>
02:45:22  INFO 
02:45:22  INFO You can now start Warpgate with:
02:45:22  INFO   ./result/bin/warpgate --config ./warpgate/config.yaml run
```
