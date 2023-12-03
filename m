From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `samba` (cross-compilation) related to `heimdal`
Date: Sun, 03 Dec 2023 17:37:27 +0000
Message-ID: <271897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271897
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Cross-compile `samba`:

```
nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.samba
```

### Build log

[Full build log](https://gist.githubusercontent.com/Majiir/59b7d6368bf8c6c7e4c11c65d98f9203/raw/54ebc6f976278742febc8a76347e48204ed98b24/gsg0p6wgdgnj4n3cz888wyi272iswmv4-samba-armv7l-unknown-linux-gnueabihf-4.19.2.drv.log)

Trailing snippet:

```
../../third_party/heimdal/lib/gss_preauth/pa_client.c:241:25: error: unknown type name ‘gss_const_cred_id_t’
  241 |                         gss_const_cred_id_t gss_cred,
      |                         ^~~~~~~~~~~~~~~~~~~
../../third_party/heimdal/lib/gss_preauth/pa_client.c:242:25: error: unknown type name ‘gss_const_OID’
  242 |                         gss_const_OID gss_mech)
      |                         ^~~~~~~~~~~~~

Waf: Leaving directory `/build/samba-4.19.2/bin/default'
Build failed
 -> task in 'gss_preauth.objlist' failed with exit status 1 (run with -v to display more information)
 -> task in 'gss_preauth.objlist' failed with exit status 1 (run with -v to display more information)
```

### Additional context

Possibly related to https://github.com/NixOS/nixpkgs/issues/259461.

### Notify maintainers

@aneeshusa 

### Metadata

nixpkgs @ 5de0b32be6e85dc1a9404c75131316e4ffbc634c (23.11)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271897
