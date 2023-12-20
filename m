From: "stessaris" <stessaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upgrade apache-ant to fix SOURCE_DATE_EPOCH bug
Date: Wed, 20 Dec 2023 13:01:15 +0000
Message-ID: <275640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275640
X-GitHub-Login: stessaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ant versions prior to 1.10.13 might fail to parse the `SOURCE_DATE_EPOCH` environment variable, setting timestamps to a wrong value (see [ant/WHATSNEW](https://github.com/apache/ant/blob/master/WHATSNEW) and [Fix integer overflow when parsing SOURCE_DATE_EPOCH by mizdebsk · Pull Request #186 · apache/ant](https://github.com/apache/ant/pull/186)). This is problematic in Nix since it sets that variable for reproducibility.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275640
