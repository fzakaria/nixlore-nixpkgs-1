From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jailbreak haskellPackages.wavefront
Date: Tue, 17 Oct 2023 14:51:27 +0000
Message-ID: <261655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261655
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The package `haskellPackages.wavefront` works fine if you `doJailbreak` it.

There is an upstream pull request to relax the version bounds: https://github.com/phaazon/wavefront/pull/8 However, it's a year old and hasn't been touched by the maintainer.

### Expected behavior

It would be nice if the package were installable from the cache since it builds fine with current dependencies.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.5.5-danctnix1-1-pinetab2, Arch Linux ARM, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/alarm/.nix-defexpr/channels/nixpkgs`
```

(I mean I can't actually get OpenGL working on this tablet, but it does build, and the full graphical thing worked on my NixOS 23.05 laptop, I just have the tablet handy and not the laptop right at this moment. If you really need the laptop's info I can get it later.)

#### Here's the dependency versions I get when I build the package on NixPkgs _unstable_ channel:

```console
Configuring wavefront-0.7.1.4...
Dependency attoparsec: using attoparsec-0.14.4
Dependency base: using base-4.16.4.0
Dependency dlist: using dlist-1.0
Dependency filepath: using filepath-1.4.2.2
Dependency mtl: using mtl-2.2.2
Dependency text: using text-1.2.5.0
Dependency transformers: using transformers-0.5.6.2
Dependency vector: using vector-0.12.3.1
```

(Again, I could get the 23.05 list too, later, if it's needed. Whatever versions are in 23.05 work too.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261655
