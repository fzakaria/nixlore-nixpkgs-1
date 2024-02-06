From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `patchShebang` gives wrong results for `env -S`
Date: Tue, 06 Feb 2024 04:46:29 +0000
Message-ID: <286626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286626
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Depending on which scenario `patchShebang with env -S` is used in, the result alters between wrong and correct.

### Scenario plain bash (wrong results)
```nix
stdenvNoCC.mkDerivation {
    name = "shebangz";
    dontUnpack = true;

    runtimeInputs = [ ];
    buildPhase = ''
        mkdir -pv "$out/bin"

        cat <<-SRC > "$out/bin/a"
        #!/usr/bin/env -S bash
        SRC

        chmod +x "$out/bin"/*
    '';
}
```
gives
```bash
#!/nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin/env -S /nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash bash
```
### Scenario other binaries (wrong result)
```nix
stdenvNoCC.mkDerivation {
    name = "shebangz";
    dontUnpack = true;

    runtimeInputs = [ hello ];
    buildPhase = ''
        mkdir -pv "$out/bin"

        cat <<-SRC > "$out/bin/a"
        #!/usr/bin/env -S hello
        SRC

        chmod +x "$out/bin"/*
    '';
}
```
gives
```bash
#!/nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin/env -S  hello
```
### Scenario bash with flags (corect results)
```nix
stdenvNoCC.mkDerivation {
    name = "shebangz";
    dontUnpack = true;

    runtimeInputs = [ ];
    buildPhase = ''
        mkdir -pv "$out/bin"

        cat <<-SRC > "$out/bin/a"
        #!/usr/bin/env -S bash --norc
        SRC

        chmod +x "$out/bin"/*
    '';
}
```
gives
```bash
#!/nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin/env -S /nix/store/cjbyb45nxiqidj95c4k1mh65azn1x896-bash-5.2-p21/bin/bash --norc
```
### Scenario other binaries with flags (wrong results)
```nix
stdenvNoCC.mkDerivation {
    name = "shebangz";
    dontUnpack = true;

    runtimeInputs = [ hello ];
    buildPhase = ''
        mkdir -pv "$out/bin"

        cat <<-SRC > "$out/bin/a"
        #!/usr/bin/env -S hello --morning
        SRC

        chmod +x "$out/bin"/*
    '';
}
```
gives (the binary is completely gone)
```bash
#!/nix/store/5idwbbv23b6vnqdicx97s3hsgrwwnj7j-coreutils-9.4/bin/env -S  --morning
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.1`
 - nixpkgs: `not found`
```
nixpkgs commit: `77d6035473768c40676b0e7c672e711a3108a7b6`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286626
