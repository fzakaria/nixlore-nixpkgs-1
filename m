From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Sat, 28 Oct 2023 14:35:53 +0000
Message-ID: <263345.c1783831973@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#issuecomment-1783831973
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a mechanism to customise Dart package derivations. If any packages require patches, they can now be easily added.

Setup hooks have replaced the old package override mechanism, and can be used to do things like set environment variables and add to the FFI runtime dependency list. We should have probably done this from the beginning, but now it's even easier as the setup hooks can be built into the package derivations themselves.

These changes allow the dependency list JSON file to be removed.
