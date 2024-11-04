From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `iwd` does not follow `networking.usePredictableInterfaceNames` (aka `Namepolicy`)
Date: Mon, 04 Nov 2024 06:09:17 +0000
Message-ID: <353583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353583
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`iwd` currently just has its `80-iwd-link` file put in `/etc/systemd/network`, and the file itself contains `NamePolicy=keep kernel`. However, this leads to the system always using the old naming scheme (`wlan0`), instead of the predictable scheme (`wlo1`).

With `networking.usePredictableInterfaceNames = true` (which it is by default),  the naming policy order should be like it is for `wpa_supplicant`, namely `database onboard slot path mac kernel keep`.

Not sure if this is just a thing on unstable (24.11pre698755.807e9154dcb1) or if it also applies to 24.05.

@dtzWill
@fpletz

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353583
