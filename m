From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "firefox: default to speech synthesis enabled"
Date: Sat, 14 Oct 2023 13:35:12 +0000
Message-ID: <261058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#259534

speech-dispatcher is 0.7 GB big mostly due to embrola-voices.


with:
```
 ➜ nix path-info -hS $(which firefox)
/nix/store/36gd5ak5kzj99fla99mbnsw1bwja2820-firefox-bin-118.0.1    2.8G
```

without:
```
 ➜ nix path-info -hS $(which firefox)
/nix/store/n5vdac59hffc8bvsy0yjbg4h61rp3349-firefox-bin-118.0.1    2.1G
``` 

So when speechd support is enabled, 25% of the closure size are taken by an optional feature the majority of people are not going to use, which is IMO way way to big.

A solution to this extreme closure size increase would be to split mbrola-voices into one package per language and make that depended on the configured locale. I do not have time to work on this, so I'd rather like to revert this than that every firefox user downloads a potential unused 0.7 GB.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261058
base-commit: 94b909b50fe08132b84177493a01fe5e76ae2bb3
