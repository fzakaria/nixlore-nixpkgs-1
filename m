From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust: S390x add native support (bootstrap files)
Date: Wed, 28 Aug 2024 09:43:27 +0000
Message-ID: <337908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337908
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

added the s390x-linux target to `pkgs/development/compilers/rust/print-hashes.sh` so that upon running the script like

```
./print-hashes.sh 1.79.0
```
to bootstrap 1.80.0 we use 1.79.0 thus with 
with 1.79.0 being the current version we to pass to the script we get the following hash value:
`s390x-unknown-linux-gnu = "1e9f1b27ce47d831108e1d1bb6ef7ab86f95bedfea843318292f821142fe1f6c";`


the hash provided by running the script with the proposed changes was then added to
`pkgs/development/compilers/rust/1_80.nix` so the rust bootstrap files can be retrived when running nix builds natively on
a s390x linux host.

 without the changes we'd get the following error message `error: missing bootstrap url for platform s390x-unknown-linux-gnu` when attempting to build things using rust natively on s390x. 


- Built on platform(s)
  - [x] s390x-linux
  - [x] `sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/337908
base-commit: afefcacba65525aac7f9d1009c9666f76aac227f
