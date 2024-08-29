From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv
Date: Thu, 29 Aug 2024 06:52:33 +0000
Message-ID: <338114.c2316843478@nixpkgs.nixlore.dev>
In-Reply-To: <338114@nixpkgs.nixlore.dev>
References: <338114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338114#issuecomment-2316843478
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sometimes filesystems cause issues, in some derivations tests relying on any fs related things are disabled for that reason. disabling a test should be pretty simple. This package fails on s390x for me as of `signal_multiple_loops`  just adding the test that fails for you in a likewise fashion to toDisable  = [ ... ] should work, your issuess seems to be highly fs dependent though.

it may make sense to disable that test for everyone as to not make assumptions on fs syscalls/operations
