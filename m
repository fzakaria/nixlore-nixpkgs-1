From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: replace the bundled ruff binary
Date: Tue, 25 Feb 2025 09:31:03 +0000
Message-ID: <384869.c2681305873@nixpkgs.nixlore.dev>
In-Reply-To: <384869@nixpkgs.nixlore.dev>
References: <384869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384869#issuecomment-2681305873
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled binary is dynamically linked and can't run on NixOS without patching it:
```shell
% result/share/vscode/extensions/charliermarsh.ruff/bundled/libs/bin/ruff
Could not start dynamically linked executable: result/share/vscode/extensions/charliermarsh.ruff/bundled/libs/bin/ruff
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

And instead of patching it, I think it's more reliable to use a properly Nix build version.

From a quick glance at the extension source, I don't think we need to replace the `ruff-lsp` file. In the code, `ruff-lsp` is referred to as the "legacy server", which should not be in use anymore. The `ruff-lsp` binary is also not directly accessed by the extension code. And finally, the shipped version has a broken shebang, so it would only ever work when invoked by a properly configured `python` environment, in which case we don't need to patch it:

```
% cat result/share/vscode/extensions/charliermarsh.ruff/bundled/libs/bin/ruff-lsp
#!/opt/hostedtoolcache/Python/3.12.4/x64/bin/python
...
```

It also didn't show up in the extension log output during my tests with the replaced `ruff` binary.
