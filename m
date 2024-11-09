From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant extraComponents "discord" fails at runtime because of missing "pkg_resources" dependency
Date: Sat, 09 Nov 2024 15:09:11 +0000
Message-ID: <354790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354790
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `"discord"` is added to the extraComponents of the home-assistant service, and I try to add the discord integration on the web interface I get the following error:
```
Nov 09 16:03:29 nuOS hass[20873]: 2024-11-09 16:03:29.651 ERROR (MainThread) [homeassistant.config_entries] Error occurred loading flow for integration discord: No module named 'pkg_resources'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. enable `services.home-assistant` with `extraComponents = [ "discord" ];`
2. in the UI of home assistant, add the discord integration
3. observe the log

### Expected behavior
I expect the discord integration to ask me for my credentials and then work

### Screenshots
![image](https://github.com/user-attachments/assets/d2bfa57f-a40c-4dd1-bca0-26950127ba16)

### Additional context
I'm on nixos commit `54aac082a4d9bb5bbc5c4e899603abfb76a3f6d6`

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354790
