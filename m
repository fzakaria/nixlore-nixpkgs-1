From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sun, 26 Nov 2023 18:28:06 +0000
Message-ID: <269551.r1749396972@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#pullrequestreview-1749396972
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Needs a test
- It seems that disabling the stub has no effect. Test cases:
   - Switch to enable
   - Switch to disable
   - Switch while disabled, but a loader that is present in `/lib`, which wasn't created by this module. E.g. it does not point to a store path, or if it is a store path, it doesn't have the expected store path name (or some other identifying feature).
