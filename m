From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Tue, 01 Jul 2025 10:57:26 +0000
Message-ID: <299542.c3023395871@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3023395871
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so jsure that the way we run NixOS tests on VM hosts like darwin is the right way.
The unpleasant workaround to partially recover the interaction with overriding is proof of that.

Perhaps the `nixosTests` should _not_ be available on non-NixOS platforms, and instead, macOS users should call a (TBD) attribute like `(import ./. { system = "aarch64-linux"; }).nixosTests.acme.onVMHost.aarch64-darwin`.
In other words, the test framework would be responsible for `onVMHost`.
By "composing" the various choices this way, we don't need to magically translate Darwin packages to Linux packages. All the overriding happens in the Linux world, and the alternate virtualizer is added last, as nature intended.

Should I remove the `setPackage` stuff for now? `extendNixOS` or a simpler `setPackage` would get the job done within the outlined alternate framework, at the cost of NixOS development on Darwin having a more different developer experience.
I do lean that way, because we can only stack so much complexity on top of unnecessary complexity.
