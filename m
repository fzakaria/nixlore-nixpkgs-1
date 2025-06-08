From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invidious: Stopped working with inv-sig-helper?
Date: Sun, 08 Jun 2025 21:11:47 +0000
Message-ID: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

For a few weeks now, I get the following error when I try to play videos with my local invidious installation:

`Missing hash key: "videoDetails" (KeyError)`

This previously solved with enabling inv-sig-helper, but it stopped working for me. Invidious doesn't seem to connect to the helper (no activity  in journalctl beyond the helper starting up. The last log line is: `Successfully fetched player`).

### Steps to reproduce

Install a basic local invidious instance,
```
services.invidious.enable = true;
services.invidious.sig-helper.enable = true;
```
Find a video and try to play it.

### Expected behaviour

The video starts playing (as it used to)

### Screenshots
````
Title: `Missing hash key: "videoDetails" (KeyError)`
Date: `2025-06-08T21:04:33Z`
Route: `/watch?v=YdOXS_9_P4U`
Version: `2025.05.17-f07859e1 @ master`

<details>
<summary>Backtrace</summary>
<p>
   
```
Missing hash key: "videoDetails" (KeyError)
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from /nix/store/yn60xbkmdvrscq3nhsaq7m42fabkcm31-invidious-2.20250517.0/bin/invidious in '??'
  from ???
```
</p>
</details>
````

### Relevant log output
```console
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /channel/UCYO_jab_esuFRV4b17>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /js/pagination.js?v=f07859e1>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /js/_helpers.js?v=f07859e1 5>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /js/watched_indicator.js 13.>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /js/handlers.js?v=f07859e1 4>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /js/themes.js?v=f07859e1 211>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/6dTyOl1fmDo/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/RQWpF2Gb-gU/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/hFMaT9oRbs4/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/Dlsa9EBKDGI/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/piJkuavhV50/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/LPZh9BOjkQs/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/EmKQsSDlaa4/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/rbu7Zu5X1zI/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /ggpht/ytc/AIdro_nFzZFPLxPZR>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/9-Jl0dxWQs8/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/YdOXS_9_P4U/mqdefault.jp>
jún 08 23:04:23 nixos invidious-start[13338]: 2025-06-08 21:04:23 UTC [info] 200 GET /vi/IQqtsm-bBRU/mqdefault.jp>
jún 08 23:04:24 nixos invidious-start[13338]: 2025-06-08 21:04:24 UTC [info] 200 GET /ggpht/p6z70ufLVjxQBXW-MUDUy>
jún 08 23:04:25 nixos invidious-start[13338]: 2025-06-08 21:04:25 UTC [info] 200 GET /vi/wjZofJX0v4M/mqdefault.jp>
jún 08 23:04:25 nixos invidious-start[13338]: 2025-06-08 21:04:25 UTC [info] 200 GET /vi/W3I3kAg2J7w/mqdefault.jp>
jún 08 23:04:25 nixos invidious-start[13338]: 2025-06-08 21:04:25 UTC [info] 200 GET /vi/Cz4Q4QOuoo8/mqdefault.jp>
jún 08 23:04:25 nixos invidious-start[13338]: 2025-06-08 21:04:25 UTC [info] 200 GET /vi/eMlx5fFNoYc/mqdefault.jp>
jún 08 23:04:28 nixos invidious-start[13338]: 2025-06-08 21:04:28 UTC [info] 200 GET /vi/QCX62YJCmGk/mqdefault.jp>
jún 08 23:04:28 nixos invidious-start[13338]: 2025-06-08 21:04:28 UTC [info] 200 GET /vi/aXRTczANuIs/mqdefault.jp>
jún 08 23:04:28 nixos invidious-start[13338]: 2025-06-08 21:04:28 UTC [info] 200 GET /vi/6a1fLEToyvU/mqdefault.jp>
jún 08 23:04:28 nixos invidious-start[13338]: 2025-06-08 21:04:28 UTC [info] 200 GET /vi/KTzGBJPuJwM/mqdefault.jp>
jún 08 23:04:33 nixos invidious-start[13338]: 2025-06-08 21:04:33 UTC [warn] Missing URLs for adaptive formats, f>
jún 08 23:04:33 nixos invidious-start[13338]: 2025-06-08 21:04:33 UTC [error] get_video: YdOXS_9_P4U : Missing ha>
jún 08 23:04:33 nixos invidious-start[13338]: 2025-06-08 21:04:33 UTC [info] 500 GET /watch?v=YdOXS_9_P4U 824.28ms

jún 08 22:37:24 nixos invidious-sig-helper-start[13334]: [2025-06-08T20:37:24Z INFO  inv_sig_helper_rust] Fetchin>
jún 08 22:37:25 nixos invidious-sig-helper-start[13334]: [2025-06-08T20:37:25Z INFO  inv_sig_helper_rust::player]>
jún 08 22:37:25 nixos invidious-sig-helper-start[13334]: [2025-06-08T20:37:25Z INFO  inv_sig_helper_rust::player]>
jún 08 22:37:25 nixos invidious-sig-helper-start[13334]: [2025-06-08T20:37:25Z INFO  inv_sig_helper_rust::player]>
jún 08 22:37:25 nixos invidious-sig-helper-start[13334]: [2025-06-08T20:37:25Z INFO  inv_sig_helper_rust] Success>
```
### Additional context

I found some discussions in their GH issues, something about invidious-companion.
https://github.com/iv-org/invidious/issues/5296#issuecomment-2869682351

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@999eagle @GaetanLepage @sbruder @pbsds

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415116
