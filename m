From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbeaver: dependencies can no longer be fetched
Date: Tue, 14 Nov 2023 09:15:24 +0000
Message-ID: <267405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267405
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The dbeaver build uses `buildMavenPackage`, which keeps the maven dependencies in a Fixed-Output Derivation (FOD). Building this FOD tries to fetch dependencies from https://dbeaver.io/eclipse-repo , which is now 404. This is obscured by the fact that the FOD is in the binary cache, but means the package cannot be rebuilt.

### Steps To Reproduce

* remove the `mvnHash` from `pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix`
* `nix build .#dbeaver`

### Notify maintainers

@jojosch @mkg20001

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267405
