From: "FireFragment" <FireFragment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Wed, 02 Jul 2025 11:06:59 +0000
Message-ID: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750
X-GitHub-Login: FireFragment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Zed is configured with a `settings.json` file. Users are expected to edit this configuration file through Zed itself.
On other distributions, zed auto-downloads a JSON language server for better editing experience. However on NixOS, Zed fails to do so which results in lack of autocompletitions and documentation tooltips. In this case, the configuration keys have to be found in web browser manually, which is generally poor UX.

### Steps to reproduce

1. Open Zed editor on NixOS without `vscode-json-language-server` in `PATH` 
2. Press CTRL+SHIFT+P and search for `zed: open settings`
3. See `Failed to run json-language-server` in the bottom left corner              
4. Click in the settings file and try activating the autocomplete popup using CTRL+SPACE. See that the options which appeared are not relevant
5. Close Zed editor and open it WITH `vscode-json-language-server` in `PATH` 
6. Open settings again
7. Activate autocomplete popup using CTRL+SPACE again. See that the option which appeared are now relevant and real settings keys                                                

### Expected behaviour

`vscode-json-language-server` should be present in `PATH` by default as we can expect all users of zed editor to edit their configuration in some way and hence make use of it. 

### Screenshots

**With JSON LSP, Zed correctly suggests configuration keys**

![Image](https://github.com/user-attachments/assets/48ca9335-d342-43b7-abd8-a971bca1089c)

**Without JSON LSP, Zed suggestions in settings file are irrelevant**

![Image](https://github.com/user-attachments/assets/d41d2ad8-785d-4b38-ae80-e60fae721699)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`


### Notify maintainers

@GaetanLepage @niklaskorz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421750
