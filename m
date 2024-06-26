From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Wed, 26 Jun 2024 10:53:01 +0000
Message-ID: <322622.patch.1de68ce1e9a7@nixpkgs.nixlore.dev>
In-Reply-To: <322622@nixpkgs.nixlore.dev>
References: <322622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322622/commits/1de68ce1e9a73cf0f7a0624c63dd74ca7f5df01a
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current beta of Xcode 16.0, xcodebuild -version fails when piped to
head. I think this is because head closes xcodebuild’s stdout after the first
line, which xcodebuild does not like.
---
[nixlore: this commit changes 41838 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/1de68ce1e9a73cf0f7a0624c63dd74ca7f5df01a.patch
