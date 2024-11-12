From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot change `database_path` for matrix-conduit service
Date: Tue, 12 Nov 2024 01:28:54 +0000
Message-ID: <355318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355318
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to change `services.matrix-conduit.global.database_path` so that I can store the database on a specific device that I've provisioned for this purpose. This is for operational purposes; there are advantages to storing user data on cloud storage volumes with triple replication vs storing on the machine's boot drive.

However, `database_path` is marked as read-only, citing the service's reliance on the `DynamicUser` mechanism:

> Note that due to using the DynamicUser feature of systemd, this value should not be changed and is set to be read only.

I don't have a deep understanding of `DynamicUser`, but I assume this is a security feature.

I am currently considering vendoring this module into my own config so that I can remove `DynamicUser`.

Is there some way we can remove this limitation directly in nixpkgs?

Maintainer: @pstn

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355318
