From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building a flake package using requireFile still fails after adding file to nix store
Date: Fri, 12 Apr 2024 14:29:57 +0000
Message-ID: <303631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building a flake package that uses `requireFile` fails (even after manually adding said file to the nix store).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a file called `foo.txt` with the contents `bar` to be the source:
    ~~~sh
    $cat > foo.txt << EOF
    bar
    EOF
    ~~~

2. Create a `flake.nix` to "package" the source file:
    ~~~nix
    {
      inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-23.11";

      outputs = { nixpkgs, ... }:
        let pkgs = nixpkgs.legacyPackages.x86_64-linux;
        in {
          packages.x86_64-linux.foo = pkgs.stdenvNoCC.mkDerivation {
            pname = "foo";
            version = "0.1";

            src = pkgs.requireFile {
              name = "foo.txt";
              url = "http://example.com/foo";
              # The hash below was computed like so:
              #
              # $ nix hash path foo.txt
              # sha256-9fhYGu9fqxcQC2Kc81qh2RMo1QcLBUBo8U+pPn+jthQ=
              #
              hash = "sha256-9fhYGu9fqxcQC2Kc81qh2RMo1QcLBUBo8U+pPn+jthQ=";
            };

            installPhase = ''
              mkdir -p $out
              cp foo.txt $out/
            '';
          };
        };
    }
    ~~~

3. Build the package:
    ~~~sh
    $ nix build .#foo
    error: builder for '/nix/store/wajij678ks1gdq6hqznss9bsgs1h5m5a-foo.txt.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file foo.txt automatically.
       > Please go to http://example.com/foo to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 foo.txt
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/foo.txt
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/wajij678ks1gdq6hqznss9bsgs1h5m5a-foo.txt.drv'.
    error: 1 dependencies of derivation '/nix/store/0066plxmg2icy3wlcx6l4jbwxbjhjfax-foo-0.1.drv' failed to build
    ~~~

4. Add the source file to the nix store as instructed:
    ~~~sh
    $ nix-store --add-fixed sha256 foo.txt
    /nix/store/rv8ckyksv5lr3r56c4p67zxcy1rqjzdc-foo.txt
    ~~~

5. Re-run the build command:
    ~~~sh
    $ nix build .#foo
    error: builder for '/nix/store/wajij678ks1gdq6hqznss9bsgs1h5m5a-foo.txt.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file foo.txt automatically.
       > Please go to http://example.com/foo to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 foo.txt
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/foo.txt
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/wajij678ks1gdq6hqznss9bsgs1h5m5a-foo.txt.drv'.
    error: 1 dependencies of derivation '/nix/store/0066plxmg2icy3wlcx6l4jbwxbjhjfax-foo-0.1.drv' failed to build
    ~~~

### Expected behavior

I expected that the second run of the build process (after manually adding the file to the nix store) should have picked up the file specified by `requireFile` and built successfully.

### Additional context

`requireFile` is documented [here](https://nixos.org/manual/nixpkgs/unstable/#requirefile).

I found someone asking a similar question [here](https://discourse.nixos.org/t/attempting-to-get-requirefile-working-to-package-proprietary-software/40863) but the only reply is to suggest a workaround.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240410.b2cf36f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303631
