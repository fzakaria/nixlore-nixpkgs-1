From: "specter42" <specter42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/home-assistant:_I_can't_parse_a_string_in_=E2=80=9Cui=5Fl?= =?utf-8?q?ovelace.yaml=E2=80=9D_with_an_exclamation_mark_in_it.?=
Date: Thu, 31 Oct 2024 15:56:32 +0000
Message-ID: <352651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352651
X-GitHub-Login: specter42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't parse a string in “ui_lovelace.yaml” with an exclamation mark. If I use an exclamation mark, the whole string is put in apostrophe.
### Steps To Reproduce
Steps to reproduce the behavior:

services.home-assistant.lovelaceConfig = {
  button_card_templates = "!include_dir_merge_named \"custom_components/ui_lovelace_minimalist/lovelace/\"";
 ...
  };

gives

  button_card_templates: '!include_dir_merge_named "custom_components/ui_lovelace_minimalist/lovelace/"'

### Expected behavior
  button_card_templates: !include_dir_merge_named "custom_components/ui_lovelace_minimalist/lovelace/"

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I guess the problem is here: https://github.com/NixOS/nixpkgs/blob/cd3e8833d70618c4eea8df06f95b364b016d4950/nixos/modules/services/home-automation/home-assistant.nix#L17C5-L17C69

### Notify maintainers

### Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.20240927.f651414`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2vmkhm30kdnics1bnj9zgblh9yr4cpyw-source`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352651
