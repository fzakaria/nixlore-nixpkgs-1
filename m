From: "Damianu" <Damianu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong timezone in Proton
Date: Thu, 29 Aug 2024 20:54:35 +0000
Message-ID: <338266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338266
X-GitHub-Login: Damianu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Games ran via steam using proton seem to have wrong timezone.


Games tested:
- Rimworld shows 20:00 instead of 22:00 (I am GMT+2 so it's showing GMT instead of my timezone)
- Valve's Deadlock shows that matchmaking closes at 2am instead of 3am (That one is weird as its only 1h offset?)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set timezone, IE ``time.timeZone = "Europe/Warsaw"``
2. Launch any game displaying real clock on steam via proton compatibility layer
3. Time should be wrong

### Expected behavior
Game should display same time as my system


### Additional context
timedatectl displays correct information:
```console
❯ timedatectl
               Local time: czw 2024-08-29 22:47:53 CEST
           Universal time: czw 2024-08-29 20:47:53 UTC
                 RTC time: czw 2024-08-29 20:47:53
                Time zone: Europe/Warsaw (CEST, +0200)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no
❯ steam-run timedatectl
               Local time: czw 2024-08-29 22:47:58 CEST
           Universal time: czw 2024-08-29 20:47:58 UTC
                 RTC time: czw 2024-08-29 20:47:58
                Time zone: Europe/Warsaw (CEST, +0200)
System clock synchronized: yes
              NTP service: active
          RTC in local TZ: no
```
### Notify maintainers
@jagajaga 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338266
