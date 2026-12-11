From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vscode-extensions.github.copilot-chat_vscodium: init at 0.71.0
Date: Fri, 11 Dec 2026 21:43:02 +0000
Message-ID: <601038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601038
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211214302.7I6dnG8ejLYb9t-hwKAlYWnWufFpOEyj3wEQCCQJOMk@z>

A followup on #600787 to make VSCodium able to use Copilot, using the method in https://github.com/VSCodium/vscodium/discussions/1487#discussioncomment-17121495.

Test by trying this package (I tried on both Linux and Darwin):
```nix
{
  vscode-with-extensions,
  vscodium,
  vscode-extensions,
}:

vscode-with-extensions.override {
  vscode = vscodium;
  vscodeExtensions = with vscode-extensions; [ github.copilot-chat_vscodium ];
}
```
You may see an error:

> An error occurred while setting up chat. Would you like to try again?
> The extension 'GitHub.copilot-chat' cannot be installed because it was not found.

This is a UI bug (coder/code-server#7660). The extension is still usable.

It seems that changing only the update script of `vscodium` does not make the CI request reviewing from its maintainers, so I manually requested.

Assisted-by: codex / gpt-6.1-sol

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601038
base-commit: 5845f98838c97f955775009bea141c8e442b692c
