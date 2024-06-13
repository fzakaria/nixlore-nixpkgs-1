From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python: automate pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 01:16:14 +0000
Message-ID: <319432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319432
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python: automate pythonRelaxDepsHook

As a test, removed `pythonRelaxDepsHook` from:
* libretranslate
* aio-geojson-generic-client
* gimme-aws-creds
* robomachine
* django-two-factor-auth

Seems to work fine.

Pending work unplanned for this PR (because this has to be accepted first):

- Remove `pythonRelaxDepsHook` globally.
- Update documentation.

CC @thiagokokada @mweinelt @fabaff @marsam @tjni @jonringer 

Considering `stable`, a back-port is important because any package not including `pythonRelaxDepsHook` will break. I've tested back-port to `release-24.05` and merges cleanly. But then, if this causes a mass rebuild. What should be done?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/319432
base-commit: 95ba433978705526d98c9885bf1bdfcc82460331
