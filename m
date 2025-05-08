From: "Neuro-NX" <Neuro-NX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xnviewmp: error when opening files in external programs
Date: Thu, 08 May 2025 22:08:08 +0000
Message-ID: <405389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405389
X-GitHub-Login: Neuro-NX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The program is unable to open files in the external program. For example, opening a video file in a video player, or image file in a graphical editing program or image viewer.

### Steps to reproduce

1. Open `xnviewmp`
2. Select a file from the browser
3. Open the file in the **associated program**. `Right click > Open with > Associated program`.
4. Open the file in an **added external program**. `Right click > Open with > Program name`.
5. Nothing happens. Errors in output log.

### Expected behaviour

File can be opened in the associated program or added external program.

### Screenshots

_No response_

### Relevant log output

```console
# "Open with > Associated program" (should be ristretto but defaults to web-browser)
xdg-mime: no method available for querying MIME type of '/path/foo.png'
xdg-mime: mimetype argument missing
Try 'xdg-mime --help' for more information.
/nix/store/ica63dp3kmg3pn04b9rh729j6dndbrl5-ungoogled-chromium-unwrapped-136.0.7103.59/libexec/chromium/chromium: symbol lookup error: /nix/store/crx87wc6rg7knivf2riz6413nj76jxrc-pango-1.54.0/lib/libpango-1.0.so.0: undefined symbol: g_once_init_leave_pointer
/nix/store/ica63dp3kmg3pn04b9rh729j6dndbrl5-ungoogled-chromium-unwrapped-136.0.7103.59/libexec/chromium/chromium: symbol lookup error: /nix/store/crx87wc6rg7knivf2riz6413nj76jxrc-pango-1.54.0/lib/libpango-1.0.so.0: undefined symbol: g_once_init_leave_pointer
xdg-open: no method available for opening 'file:///path/foo.png'

# "Open with > ristretto" (ristretto added as an external program)
/run/current-system/sw/bin/ristretto: symbol lookup error: /nix/store/lp1izdi62capb7aa499k83i946sz7v7g-json-glib-1.10.0/lib/libjson-glib-1.0.so.0: undefined symbol: g_atomic_ref_count_inc
```

### Additional context

- I have already defined the default associated programs using xdg which writes to file `~/.config/mimeapps.list`. It should not be opening images in the web-browser but `ristretto`.

- The program has two ways of opening external programs.

  **"Associated program"**

  Which means to open the file in the associated programs set by `xdg`.

  **"Added external program"**

  Which are executables added, that can be selected from the `Open with` menu item.

  To add a program, follow these steps.
  1. select an item in the browser.
  2. Then `Right click > Open with > Configure programs`.
  3. Then point to an executable, which can be found in path `/run/current-system/sw/bin`. It also supports shell scripts, that can execute a program by parsing the positional arg "$1" as the input file.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.89, NixOS, 24.11 (Vicuna), 24.11.20250505.5b35d24`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.14`
- channels(root): `"nixos-24.05"`
- nixpkgs: `/nix/store/ya2jssw2nrpkhh9vy1wc2455ck5gcwp5-source`

### Notify maintainers

@oddlama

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405389
