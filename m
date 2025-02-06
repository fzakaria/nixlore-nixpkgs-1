From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: "music_assistant" integration does not find "mass"
Date: Thu, 06 Feb 2025 13:11:26 +0000
Message-ID: <379830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379830
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am using `home-assistant` from unstable although my system is deployed from stable nixos. The `music_assistant` integration fails to find the `mass` package:


### Steps to reproduce

Enable the "music_assistant" integration in the home-assistant service

### Expected behaviour

Integration loads successfully.

### Screenshots

_No response_

### Relevant log output

```console
Feb 06 13:18:25 home hass[174427]: Traceback (most recent call last):
Feb 06 13:18:25 home hass[174427]:   File "/nix/store/x9222s87a0g16n873rpmrickw39zalh9-homeassistant-2025.1.2/lib/python3.13/site-packages/homeassistant/components/config/config_entries.py", line 518, in async_forward_config_entry_changes
Feb 06 13:18:25 home hass[174427]:     integration = async_get_loaded_integration(hass, entry.domain)
Feb 06 13:18:25 home hass[174427]:   File "/nix/store/x9222s87a0g16n873rpmrickw39zalh9-homeassistant-2025.1.2/lib/python3.13/site-packages/homeassistant/loader.py", line 1352, in async_get_loaded_integration
Feb 06 13:18:25 home hass[174427]:     raise IntegrationNotLoaded(domain)
Feb 06 13:18:25 home hass[174427]: homeassistant.loader.IntegrationNotLoaded: Integration 'mass' not loaded.
```

### Additional context

_No response_

### System metadata

```
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/lzrs17sc8bhi87nb1y1q1bas73j6q10y-stdenv-linux
copying path '/nix/store/lzrs17sc8bhi87nb1y1q1bas73j6q10y-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20250119.107d5ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/var/src/nixpkgs`
```

### Notify maintainers

@fabaff @Mic92 (sorry, not sure how to ping the whole HA team)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379830
