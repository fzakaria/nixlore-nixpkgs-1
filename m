From: "TYTheBeast" <TYTheBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: open_webui.apps.retrieval.utils cannot determine model snapshot
Date: Wed, 15 Jan 2025 12:45:35 +0000
Message-ID: <374047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374047
X-GitHub-Login: TYTheBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

A fresh install of open-webui with the following nix config:
```nix
  # Enable Open WebUI Service
  services.open-webui = {
    enable = true;
    openFirewall = true;
    port = 8080;
  };

  environment = {
    systemPackages = with pkgs; [
      #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
      #  wget
      open-webui
    ];
  };
```

yields the logs errors with `journalctl -u open-webui.service`

### Steps to reproduce

1. Install open-webui as a system package
2. Enable its service
3. Inspect service's logs

### Expected behaviour

A log with no errors should've been displayed, as it happens on my EndeavourOS partition

### Screenshots

_No response_

### Relevant log output

```console
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]: ERROR [open_webui.apps.retrieval.utils] Cannot determine model snapshot path: Cannot find an appropriate cached snapshot folder for the specified revision on the local disk and outgoing traffic has been disabled. To enable repo look-ups and downloads online, pass '\''local_files_only=False'\'' as input.': File name too long
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]: Traceback (most recent call last):': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:   File "/nix/store/ccxiw3ndk0vzv74abg4gkx31s5np22ab-open-webui-0.3.35/lib/python3.11/site-packages/open_webui/apps/retrieval/utils.py", line 461, in get_model_path': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:     model_repo_path = snapshot_download(**snapshot_kwargs)': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:   File "/nix/store/z37qf390irva4j9cj5i17rsq4vmgs575-python3.11-huggingface-hub-0.26.2/lib/python3.11/site-packages/huggingface_hub/utils/_validators.py", line 114, in _inner_fn': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:     return fn(*args, **kwargs)': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:            ^^^^^^^^^^^^^^^^^^^': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:   File "/nix/store/z37qf390irva4j9cj5i17rsq4vmgs575-python3.11-huggingface-hub-0.26.2/lib/python3.11/site-packages/huggingface_hub/_snapshot_download.py", line 219, in snapshot_download': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]:     raise LocalEntryNotFoundError(': No such file or directory
cat: 'gen 15 13:34:46 xnefas-pc open-webui[1396693]: huggingface_hub.errors.LocalEntryNotFoundError: Cannot find an appropriate cached snapshot folder for the specified revision on the local disk and outgoing traffic has been disabled. To enable repo look-ups and downloads online, pass '\''local_files_only=False'\'' as input.': File name too long
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.713063.635e887b4852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@shivaraj-bh 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/374047
