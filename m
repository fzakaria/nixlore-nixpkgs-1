From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recoll: recollindex: filters/rcljoplin.py broken
Date: Tue, 14 May 2024 10:22:27 +0000
Message-ID: <311619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311619
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
recollindex fails after updating from nixos-23.11 to nixos-24.05:
```
Traceback (most recent call last):
  File "/nix/store/w6lwr22vqqrg89hjpryg33ppqxqbh7jg-recoll-1.37.5/share/recoll/filters/rcljoplin.py", line 53, in <module>
    from recoll import recoll
ModuleNotFoundError: No module named 'recoll'
:2:index/indexer.cpp:257::ConfIndexer: JOPLIN: /nix/store/w6lwr22vqqrg89hjpryg33ppqxqbh7jg-recoll-1.37.5/share/recoll/filters/rcljoplin.py index failed with status 100
```
### Steps To Reproduce
call `recollindex`

### Expected behavior
recollindex is expected to finish without fatal errors

### Additional context
I suppose this to be a regression introduced by un-double-wrapping via https://github.com/NixOS/nixpkgs/pull/272854, in particular https://github.com/NixOS/nixpkgs/commit/5e29e79f8b4316575988d1ad664278131a5ff6d9

### Notify maintainers
@annaleeleaves @jcumming @ehmry

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240511.062ca2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/pfc56yr7y3wflvbgnrpscf2n1m4j3xd7-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311619
