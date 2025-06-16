From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.chromadb (flaky test: test_multimodal)
Date: Mon, 16 Jun 2025 17:34:31 +0000
Message-ID: <417287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417287
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable-Small (25.11)

### Steps to reproduce

- Rebuild on unstable-small

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300237185

### Relevant log output

```console
✦ ❯ nixos-rebuild switch --sudo
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
trace: evaluation warning: codebam profile: stylix: qt: `config.stylix.targets.qt.platform` other than 'qtct' are currently unsupported: kde6. Support may be added in the future.
trace: evaluation warning: makano profile: stylix: qt: `config.stylix.targets.qt.platform` other than 'qtct' are currently unsupported: kde6. Support may be added in the future.
error: builder for '/nix/store/ylvv8hfzv60myk1z1z8w50frk9x57mmm-python3.12-chromadb-1.0.12.drv' failed with exit code 2;
       last 25 log lines:
       > chromadb/test/configurations/test_configurations.py:13: 16 warnings
       >   /build/source/chromadb/test/configurations/test_configurations.py:13: PytestCollectionWarning: cannot collect test class 'TestConfiguration' because it has a __init__ constructor (from: chromadb/test/configurations/test_configurations.py)
       >     class TestConfiguration(ConfigurationInternal):
       >
       > chromadb/test/data_loader/test_data_loader.py: 18 warnings
       > chromadb/test/api/test_limit_offset.py: 300 warnings
       > chromadb/test/client/test_database_tenant_auth.py: 200 warnings
       >   /build/source/chromadb/api/types.py:603: DeprecationWarning: The EmbeddingFunction class does not implement name(). This will be required in a future version.
       >     self.name() is NotImplemented
       >
       > chromadb/test/data_loader/test_data_loader.py: 16 warnings
       > chromadb/test/api/test_limit_offset.py: 300 warnings
       >   /build/source/chromadb/api/collection_configuration.py:50: DeprecationWarning: legacy embedding function config
       >     return load_collection_configuration_from_json(config_json_map)
       >
       > chromadb/test/ef/test_custom_ef.py::test_legacy_custom_ef
       >   /build/source/chromadb/test/ef/test_custom_ef.py:57: DeprecationWarning: The class LegacyCustomEmbeddingFunction does not implement __init__. This will be required in a future version.
       >     ef = LegacyCustomEmbeddingFunction()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR chromadb/test/ef/test_multimodal_ef.py::test_multimodal - ValueError: An instance of Chroma already exists for ephemeral with different settings
       > !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
       > !!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 1 failures !!!!!!!!!!!!!
       > ======= 66 passed, 6 skipped, 851 warnings, 1 error in 92.74s (0:01:32) ========
       For full logs, run 'nix log /nix/store/ylvv8hfzv60myk1z1z8w50frk9x57mmm-python3.12-chromadb-1.0.12.drv'.
error: 1 dependencies of derivation '/nix/store/4qbv4bhdp3s79kfx2c969drm0m1b43qj-open-webui-0.6.14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s2r92r9l99v5096z9bnd57ihxn16mfip-unit-open-webui.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nakxj8jp87la3685dfr41ps82mv3yf7c-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pm1ai0liwvlgmcg8036zh1a2zfhpa6ah-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c88jz9rijb33iwj8g4yylkphscqm29is-nixos-system-nixos-desktop-25.11.20250615.0fbc85d.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///etc/nixos#nixosConfigurations."nixos-desktop".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.
```

### Additional context

I have this package in my closure because of `open-webui`, so that package fails to work right now.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250615.0fbc85d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250615-7453e29
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/codebam/.config/nix/nix.conf:/nix/store/g6zzwbw25w2wwh1gb680871bxa7hfny4-stylix-kde-config/nix/nix.conf:/home/codebam/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/codebam/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/codebam/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/codebam/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/l0c82c26z8xl53xhy2r0y099nnl14r76-lix-2.94.0-dev-pre20250615-7453e29/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0svcklj4v68p5ipx04a832z4hr8c8lv9-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417287
