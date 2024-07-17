From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Static libcurl cannot be linked by itself
Date: Wed, 17 Jul 2024 11:39:58 +0000
Message-ID: <327894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327894
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to link against `libcurl` from `pkgsStatic.curl` with only `-lcurl` will fail with lots of linking error, because the link-time dependencies are not correctly propagated.

### Steps To Reproduce
```nix
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
runCommandCC "test" { buildInputs = [ pkgsStatic.curl ]; } ''
  cat <<EOF >test.c
  char curl_global_init ();
  int main(void) {
      return curl_global_init ();
  }
  EOF
  gcc test.c -lcurl # -lnghttp2 -lssl -lcrypto -lssh2 -lz -lzstd -lpsl -lidn2 -lunistring
  cp a.out $out
''
```
### Expected behavior

`gcc test.c -lcurl` should just work without having to specify all the transitive dependencies.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8-200.fc40.x86_64, Fedora Linux, 40 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - nixpkgs: `/etc/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327894
