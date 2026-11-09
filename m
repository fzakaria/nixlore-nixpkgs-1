From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] apache-airflow: 3.3.2 -> 3.4.1; clean up, fixes and refactor
Date: Mon, 09 Nov 2026 22:47:44 +0000
Message-ID: <585749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585749
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109224744.tYrZUeawXMghOimD0f2fhukM8kJZIfe_5HrbqfPjmj4@z>

- bump dependencies and rebase on master
- Update `apache-airflow` from 3.3.2 to 3.4.0 ([release notes](https://airflow.apache.org/docs/apache-airflow/3.4.0/release_notes.html)); upd: to 3.4.1.
- Clean up packaging and fix `enabledProviders` CLI symlink.
- Improve update scripts.
- Fix `python3.withPackages` `buildEnv` collisions:
  - Only copy the data files `task-sdk` reads (`config.yml`, `provider_config_fallback_defaults.cfg`, `unit_tests.cfg`) from `airflow-core/src/airflow/config_templates/` to avoid duplicate `.pyc` bytecode with mismatched store paths.
  - Remove the duplicate `bin/airflow` from `airflowCore` so it does not collide with `apache-airflow`'s `bin/airflow` symlink.
  - Re-expose `apache-airflow` in `passthru.pythonPackages`.

Fixes #587274

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585749
base-commit: e353c1182a03116ab466431d643f0b197fb34e94
