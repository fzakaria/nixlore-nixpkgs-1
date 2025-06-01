From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Sun, 01 Jun 2025 23:54:28 +0000
Message-ID: <384972.c2928142944@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#issuecomment-2928142944
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a fix for this, it appears a few more binaries, like `cf_gen`, are also not included. This is a regression from the squid 6 packaging, the best path is likely to get `make install` working (again) to ensure we catch all relevant artifacts. 

This was my mistake here for not comparing the new/old outputs after overriding the `installPhase`. IIRC, the background for the override was that some artifacts for `mime.conf` etc. were missing. There is likely a better solution possible that uses `make install` + the additional files.

As long as 24.11 is supported, and you need these binaries, a workaround is likely to stick with squid 6 for now. It will likely take a few more weeks for me to make time for this at $work. A PR addresses this and/ or/ either extends the test for binaries, like `security_file_certgen` would of course also be welcome.
