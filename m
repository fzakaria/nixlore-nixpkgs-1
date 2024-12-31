From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Tue, 31 Dec 2024 20:50:36 +0000
Message-ID: <369777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369777
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build .#ceph` with the changes in this https://github.com/NixOS/nixpkgs/pull/369622

## Build log

`nix build .#ceph`
```
$ nix build .#ceph
...
/build/ceph-19.2.0/src/osd/osd_types.h: In lambda function:
/build/ceph-19.2.0/src/common/dout.h:196:73: error: call to non-'constexpr' function 'virtual unsigned int DoutPrefixProvider::get_subsys() const'
  196 |     dout_impl(pdpp->get_cct(), ceph::dout::need_dynamic(pdpp->get_subsys()), v) \
      |                                                         ~~~~~~~~~~~~~~~~^~
/build/ceph-19.2.0/src/common/dout.h:167:58: note: in definition of macro 'dout_impl'
  167 |       return (cctX->_conf->subsys.template should_gather<sub, v>());    \
      |                                                          ^~~
/build/ceph-19.2.0/src/osd/osd_types.h:3704:3: note: in expansion of macro 'ldpp_dout'
 3704 |   ldpp_dout(dpp, 10) << "build_prior all_probe " << all_probe << dendl;
      |   ^~~~~~~~~
/build/ceph-19.2.0/src/common/dout.h:63:20: note: 'virtual unsigned int DoutPrefixProvider::get_subsys() const' declared here
   63 |   virtual unsigned get_subsys() const = 0;
      |                    ^~~~~~~~~~
...
```
## Additional context

See https://github.com/NixOS/nixpkgs/pull/369622#issue-2764230927. @emilazy says this might be related to GCC 14: https://github.com/NixOS/nixpkgs/pull/369622#issuecomment-2566454379.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369777
