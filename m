From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix UI language selection in virtualbox
Date: Wed, 27 Nov 2024 10:23:09 +0000
Message-ID: <358400.c2503492360@nixpkgs.nixlore.dev>
In-Reply-To: <358400@nixpkgs.nixlore.dev>
References: <358400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358400#issuecomment-2503492360
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: All tests pass, I approve this PR without any reservations, I'm sorry for the false alarm.

---

> Does this test pass without the cherry-picked commit?

Yes.  To avoid nix just fetching the test's result from the binary cache, I added an extra empty line somewhere in the test's python code, and it built flawlessly.

Today I tried again, with the exact same tree as yesterday.  Now `simple-gui` failed, also after 15 or more minutes, with a different error: `VirtualBox VM didn't shut down within 2 minutes`.  After adding some debug `print` statements, `simple-gui` passed, but `simple-cli` timed out (didn't note the error this time).  Then I retried from pure `nixos-unstable` and re-ran the tests again (by adding empty lines to the code).  Again, `net-hostonlyif` failed (with the same error as yesterday).

*sigh*

Maybe there is some -- very time consuming and therefore very frustrating -- flakeyness somewhere in the test's logic.  However, after searching for "`nixos.tests.virtualbox`" in https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-jobs , it seems Hydra is not experiencing that flakeyness.

In any case, I no longer see this PR at fault for any test-related trouble.  Sorry for the confusion, @acmelabrat .  From my point of view, your PR can (and should) be merged!
