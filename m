From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd-mpris fails to evaluate
Date: Fri, 29 Mar 2024 03:15:01 +0000
Message-ID: <299896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299896
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
mpd-mpris fails to evaluate/build with error 
```
┃        error: buildGoModule: Expect vendorHash instead of vendorSha256
````
### Steps To Reproduce
Steps to reproduce the behavior:
1. use pkgs.mpd-mpris in nix config
```
  services.mpd-mpris = {
    enable = true;
    package = inputs.mpd-mpris.packages.${pkgs.system}.default;
  };
```


### Expected behavior
mpd-mpris evaluates 

### Backtrace
```

       error: buildGoModule: Expect vendorHash instead of vendorSha256
┏━ 1 Errors: 
 ⋮ 
┃          whose name attribute is located at /nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source/pkgs/stdenv/generic/make-derivation.nix:331:7
┃ 
┃        … while evaluating attribute 'configurePhase' of derivation 'mpd-mpris'
┃ 
┃          at /nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source/pkgs/build-support/go/module.nix:172:5:
┃ 
┃           171|
┃           172|     configurePhase = args.configurePhase or (''
┃              |     ^
┃           173|       runHook preConfigure
┃ 
┃        … from call site
┃ 
┃          at /nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source/pkgs/build-support/go/module.nix:180:10:
┃ 
┃           179|       cd "$modRoot"
┃           180|     '' + lib.optionalString (vendorHash != null) ''
┃              |          ^
┃           181|       ${if proxyVendor then ''
┃ 
┃        … while calling 'optionalString'
┃ 
┃          at /nix/store/371rdljjbpd9njxnrzns793apg1x1x2k-source/lib/strings.nix:256:5:
┃ 
┃           255|     # String to return if condition is true
┃           256|     string: if cond then string else "";
┃              |     ^
┃           257|
┃ 
┃        error: buildGoModule: Expect vendorHash instead of vendorSha2
```


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240327.feb8fc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/dmp3z6ddhbc4g3vknw5jpn4g0z7931vm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299896
