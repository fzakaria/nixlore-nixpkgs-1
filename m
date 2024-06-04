From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: remove `http-parser`
Date: Tue, 04 Jun 2024 18:29:05 +0000
Message-ID: <317263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317263
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`http-parser` is an [abandoned project as of November 2022](https://github.com/nodejs/http-parser) and considering it's meant to parse arbitrary input over HTTP, keeping the package around likely constitutes a security risk. Though there aren't open publicised CVEs that I could find for `http-parser` itself, the followup project `llhttp` [does in fact have several CVEs](https://cve.mitre.org/cgi-bin/cvekey.cgi?keyword=llhttp), which ups the risk for an abandoned project IMO.

Current dependents are:
- [x] jami #324577
- [x] purple-matrix #439346
- [x] ~~zammad~~
- [x] libgit2 #317275
- [x] opendht #356718
- [x] python3Packages.bjoern #439342
- [ ] webdis
- [x] nodejs #439353
- [ ] slurm
- [x] sssd #320116
- [ ] tang
- [ ] inspircd
- [ ] hey-mail
- [ ] psi-plus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317263
