From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.hostPlatform.bash fails to build if buildPlatform.config==hostPlatform.config but buildPlatform!=hostPlatform
Date: Thu, 02 Nov 2023 10:39:46 +0000
Message-ID: <264989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a longstanding bug (probably more than one of them) where packages don't build properly if the `buildPlatform` and `hostPlatform` are not equal, but yet have equal `.config` attributes.

The equality test for platforms was made more forgiving by

- https://github.com/NixOS/nixpkgs/pull/237512

but this merely concealed the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264989
