From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Tue, 28 May 2024 12:54:51 +0000
Message-ID: <300070.c2135148977@nixpkgs.nixlore.dev>
In-Reply-To: <300070@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#issuecomment-2135148977
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it be possible to get the changes to `pkgs/` merged first

I've gone ahead and opened the PR for that. If that does get merged, you can already use the static binfmt interpreter with

```nix
boot.binfmt.registrations = lib.genAttrs ["aarch64-linux" "armv7l-linux" "riscv64-linux"] (sys: {
  interpreter = "${pkgs.pkgsStatic.qemu-user}/bin/qemu-${(lib.systems.elaborate sys).qemuArch}";
  wrapInterpreterInShell = false;
  preserveArgvZero = true;
  matchCredentials = true;
  fixBinary = true;
});
```

so figuring out the module setup is less pressing. Though at least a test that ensures that `pkgsStatic.qemu-user` stays compiling/working would necessary, right?
