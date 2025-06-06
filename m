From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi.packages.sendtokodi: PYTHONPATH is incorrect
Date: Fri, 06 Jun 2025 22:42:56 +0000
Message-ID: <414603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414603
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

using `pkgs.kodi.withPackages (p: [ p.sendtokodi ])` can be a problem if combined with other `kodi` addons

this line pollutes `PYTHONPATH` with potentially conflicting values:
https://github.com/NixOS/nixpkgs/blob/4792576cb003c994bd7cc1edada3129def20b27d/pkgs/applications/video/kodi/addons/sendtokodi/default.nix#L40

for example:
```
nix-repl> lib.strings.splitString ":" (pkgs.kodi.pythonPackages.makePythonPath [ pkgs.kodi.pythonPackages.yt-dlp ])
[
  "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/site-packages"
  "/nix/store/0jz2mjr3ap6gm8ls0ycaml96kdvr8c14-yt-dlp-2025.4.30/lib/python3.12/site-packages"
  "/nix/store/kzgmnwzj9y5lcys6m6ck48p720a8yc5j-python3.12-curl-cffi-0.7.4/lib/python3.12/site-packages"
  "/nix/store/xig5nxjhxf419kwbsay8fdbzkhnnqics-python3.12-brotli-1.1.0/lib/python3.12/site-packages"
  "/nix/store/y85rrr4sx62x27fka04sncbbd7g8g59j-python3.12-certifi-2025.01.31/lib/python3.12/site-packages"
  "/nix/store/03az0g8ixwknwwdhbk4yfqrajli5wqlp-python3.12-mutagen-1.47.0/lib/python3.12/site-packages"
  "/nix/store/kyxcsmk6m1j5czlsyq038xpnpfa55j6r-python3.12-pycryptodomex-3.21.0/lib/python3.12/site-packages"
  "/nix/store/0lln9m37mw7cjdf02krfpiwd4clwdlwl-python3.12-requests-2.32.3/lib/python3.12/site-packages"
  "/nix/store/lf8ilk72n59c1yg7zbwvqd5mimlqzpqk-python3.12-urllib3-2.3.0/lib/python3.12/site-packages"
  "/nix/store/3yjl2rlkpxqmlclgsc0gk7iqzzgr8dhg-python3.12-websockets-15.0.1/lib/python3.12/site-packages"
  "/nix/store/w56z2iwqp4c3k0bx1rnh2kkmh8jysk48-python3.12-cffi-1.17.1/lib/python3.12/site-packages"
  "/nix/store/wp9jpa0csfsbz6d8l07w6pjah7i7apqd-python3.12-secretstorage-3.3.3/lib/python3.12/site-packages"
  "/nix/store/d52qvak789g813n4nb8ghlsvi2r2yifh-python3.12-typing-extensions-4.13.2/lib/python3.12/site-packages"
  "/nix/store/mhscxvpf98amzkih54jyhqpw7xx6i5lc-python3.12-pycparser-2.22/lib/python3.12/site-packages"
  "/nix/store/azbbrwb8glahagaqqsaa4akv20903lm3-python3.12-charset-normalizer-3.4.1/lib/python3.12/site-packages"
  "/nix/store/n0v27hx3n5sc51z833jbmkgi4sm086qg-python3.12-idna-3.10/lib/python3.12/site-packages"
  "/nix/store/vg7494b4p4if8a126w3ickkphc559idb-python3.12-cryptography-44.0.2/lib/python3.12/site-packages"
  "/nix/store/w8cwb361fbv0jf4zmrl6mx7is9ag0fw0-python3.12-jeepney-0.9/lib/python3.12/site-packages"
]
```

why is it a problem? `kodi` packages a few of its own `python` libraries like `requests`, etc... as addons - hence we can't just use our python libraries... in addition to that, `kodi` tests against specific versions of these `python` libraries and manages them via its own package management, which we tie into

i'm not sure what the solution is here 🤔 what do `kodi` users on other distros do for this addon? how do other `kodi` users ensure the `python` requirements of `sendtokodi` are available on `PYTHONPATH` without conflicting with existing libraries on `PYTHONPATH`?

### Steps to reproduce

this ended up impacting me in very odd ways... not entirely sure how to reliably reproduce, but presumably you need to get `kodi` to load addons with conflicting `PYTHONPATH` in a specific order maybe? i have 2 `kodi` profiles and this impacted one but not the other... strange 🤔

### Expected behaviour

`kodi` should load addons without conflicting entries in `PYTHONPATH`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source`

### Notify maintainers

@pks-t do you have any ideas here? is this something you have any capacity to dig into?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414603
