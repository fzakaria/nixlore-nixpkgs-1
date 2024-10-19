From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre
Date: Sat, 19 Oct 2024 12:07:37 +0000
Message-ID: <349755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349755
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `inputs.nixpkgs.url = flake:nixpkgs/nixos-unstable;`
1. `environment.systemPackages = [ calibre ];`
1. `sudo nixos-rebuild dry-activate`

### Build log

```
error: builder for '/nix/store/pnbs60kxzjql345dg97ckvk8wjcb16sq-calibre-7.16.0.drv' failed with exit code 139;
       last 10 log lines:
       > test_range_parsing (calibre.srv.tests.http.TestHTTP.test_range_parsing)
       > Test parsing of Range header ... ok [0.0 s]
       > test_static_generation (calibre.srv.tests.http.TestHTTP.test_static_generation)
       > Test static generation ... ok [0.0 s]
       > test_basic_css_transforms (calibre.srv.tests.fast_css_transform.TestTransform.test_basic_css_transforms) ... ok [0.0 s]
       > test_number_parsing (calibre.srv.tests.fast_css_transform.TestTransform.test_number_parsing) ... ok [0.0 s]
       > Fontconfig error: Cannot load default config file: No such file: (null)
       > test_char_count (calibre.srv.tests.content.ContentTest.test_char_count) ... ok [0.3 s]
       > test_get (calibre.srv.tests.content.ContentTest.test_get)
       > Test /get ... /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux/setup: line 1721: 20778 Segmentation fault      (core dumped) python setup.py test ${EXCLUDED_FLAGS[@]}
```

https://gist.github.com/devurandom/9744aa8b7555e78069d0ee6d5ce54c06

### Additional context

My `flake.lock`:
```json
{
  "nodes": {
    "home-manager": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1729321331,
        "narHash": "sha256-KVyQq+ez/oB30/WbdNgVD8g/bda34z8NiU187QKQb74=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "122f70545b29ccb922e655b08acfe05bfb44ec68",
        "type": "github"
      },
      "original": {
        "id": "home-manager",
        "type": "indirect"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1729256560,
        "narHash": "sha256-/uilDXvCIEs3C9l73JTACm4quuHUsIHcns1c+cHUJwA=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "ref": "nixos-unstable",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "home-manager": "home-manager",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

### Notify maintainers

@pSub

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.1, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349755
