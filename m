From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 20 Apr 2025 00:28:30 +0000
Message-ID: <393359.c2816921496@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2816921496
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the Java team, OpenJDK 23 is end-of-life and should be dropped before NixOS 25.05 is released.

We need to make sure that all LTS releases of various JDKs are up-to-date.

OpenJDK 24 will most likely go EOL during the support period for 25.05, but I think we'll just `knownVulnerabilities` it when that happens. (There is talk of just making an `openjdk_latest` package so that we don't have this problem.)

Gradle 7 will most likely go EOL during the support period for 25.05. I think the plan is to `knownVulnerabilities` it when Gradle 9 is released, and then drop it on `unstable` once we've [removed as many dependencies on it as we can](https://github.com/NixOS/nixpkgs/issues/358845).

It was also pointed out of that Bazel 5 is EOL and should probably be dropped before the release, but that is outside of the scope of the Java team.
