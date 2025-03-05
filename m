From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] edukai: 4.0 -> 5.0
Date: Wed, 05 Mar 2025 23:48:02 +0000
Message-ID: <387437.r2662746782@nixpkgs.nixlore.dev>
In-Reply-To: <387437@nixpkgs.nixlore.dev>
References: <387437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387437#pullrequestreview-2662746782
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It builds successfully on x86_64-linux (NixOS):

```console
[shamrock@nixos-20250125:~/Projects/NixOS/nixpkgs]$ nix build --impure --no-link --print-out-paths -L nixpkgs-local-unstable#edukai
trace: Unfree package edukai found.
edukai> trying https://language.moe.gov.tw/001/Upload/Files/site_content/M0001/edukai-5.0.zip
edukai>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
edukai>                                  Dload  Upload   Total   Spent    Left  Speed
edukai> 100  9.8M  100  9.8M    0     0  1649k      0  0:00:06  0:00:06 --:--:-- 1776k
edukai> unpacking source archive /build/edukai-5.0.zip
edukai> Running phase: unpackPhase
edukai> unpacking source archive /nix/store/7l9rc1dnxqzisdmw8gkhp2b0q126bdqw-edukai-5.0
edukai> source root is edukai-5.0
edukai> Running phase: patchPhase
edukai> Running phase: updateAutotoolsGnuConfigScriptsPhase
edukai> Running phase: configurePhase
edukai> no configure script, doing nothing
edukai> Running phase: buildPhase
edukai> no Makefile or custom buildPhase, doing nothing
edukai> Running phase: installPhase
edukai> Running phase: fixupPhase
edukai> shrinking RPATHs of ELF executables and libraries in /nix/store/0hcx193wylra2wal2zqsp4zmi1nf1b64-edukai-5.0
edukai> checking for references to /build/ in /nix/store/0hcx193wylra2wal2zqsp4zmi1nf1b64-edukai-5.0...
edukai> patching script interpreter paths in /nix/store/0hcx193wylra2wal2zqsp4zmi1nf1b64-edukai-5.0
/nix/store/0hcx193wylra2wal2zqsp4zmi1nf1b64-edukai-5.0

[shamrock@nixos-20250125:~/Projects/NixOS/nixpkgs]$ nix run nixpkgs-local#tree -- -a /nix/store/0hcx193wylra2wal2zqsp4zmi1nf1b64-edukai-5.0
/nix/store/0hcx193wylra2wal2zqsp4zmi1nf1b64-edukai-5.0
└── share
    └── fonts
        └── edukai-5.0.ttf

3 directories, 1 file
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
