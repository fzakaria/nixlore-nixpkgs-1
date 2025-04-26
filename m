From: "ZhiZe-ZG" <ZhiZe-ZG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.github.copilot: edition error
Date: Sat, 26 Apr 2025 10:43:12 +0000
Message-ID: <401996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401996
X-GitHub-Login: ZhiZe-ZG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

In vscode, open copilot chat will show "The Pre-Release version of the GitHub Copilot Chat extension is not currently supported in the stable version of VS Code."

I find the vscode version is `1.99.3` while the version of copilot chat is locked for vscode 1.98 (reference: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/vscode/extensions/default.nix#L2117)

```nix
github.copilot-chat = buildVscodeMarketplaceExtension {
        mktplcRef = {
          publisher = "github";
          name = "copilot-chat";
          # Verify which version is available with nix run nixpkgs#vsce -- show github.copilot-chat --json
          version = "0.26.2025040204"; # latest compatible with vscode ^1.98
          hash = "sha256-grG/pn+R4paCqkSx6DGzKjyjQVZ2FINRxdpXynGF35g=";
        };
        meta = {
          description = "GitHub Copilot Chat is a companion extension to GitHub Copilot that houses experimental chat features";
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=GitHub.copilot-chat";
          homepage = "https://github.com/features/copilot";
          license = lib.licenses.unfree;
          maintainers = [ lib.maintainers.laurent-f1z1 ];
        };
      };
```

Maybe this is the reason?

The vscode itself have a insider version and many vscode plugin has pre-releases. I suggest split the stable vscode and insider vscode into two packages with their own plugin environments.

### Steps to reproduce

put these into your home.nix and open vscode. Login with github account and open github copilot sidebar. Then ask it some questions.:

```
home.packages =
    with pkgs;
    [
      # IDE Framework & IDE
      (vscode-with-extensions.override {
        vscodeExtensions =
          with vscode-extensions;
          [
            dracula-theme.theme-dracula
            vscode-extensions.github.copilot
            vscode-extensions.github.copilot-chat
            vscode-extensions.pkief.material-icon-theme
            vscode-extensions.pkief.material-product-icons
          ];
      })
    ]
```

### Expected behaviour

The copilot chat side bar work as normal.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250423.507b630`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/bhiwv7346m46p0xir6wk8xiz9k5gvj76-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/401996
