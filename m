From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph (on `staging`)
Date: Thu, 28 Nov 2024 02:39:22 +0000
Message-ID: <359723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359723
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph pins an old `cryptography` for arcane reasons; the rest of the ecosystem has moved beyond it which is causing this failure on `staging` after the latest batch of Python updates:

```
┃             ┌─ ⚠ python3.11-trustme-1.2.0 failed with exit code 1 after ⏱ 9s in pytestCheckPhase
┃          ┌─ ⏸ python3.11-requests-toolbelt-1.0.0
┃       ┌─ ⏸ python3.11-cheroot-10.0.1
┃    ┌─ ⏸ python3.11-cherrypy-18.10.0
┃ ┌─ ⏸ python3-3.11.10-env
┃ ⏸ ceph-19.2.0
```

A `trustme` test fails because it is calling `cryptography` methods that are not present in the version Ceph pins. It looks like it’s a [convenience library for writing tests](https://github.com/python-trio/trustme), so it’s possible that the fix will be as simple as turning off tests in `requests-toolbelt`.

cc @nh2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359723
