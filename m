From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchFromGitHub` with `fetchSubmodules` have issues with HTTPS when using an alternate nix store
Date: Sun, 29 Sep 2024 06:53:48 +0000
Message-ID: <345226.c2381135444@nixpkgs.nixlore.dev>
In-Reply-To: <345226@nixpkgs.nixlore.dev>
References: <345226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345226#issuecomment-2381135444
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`911aa1440f40405f13f9252e2eb8ffc12f269090` is definitely the cause, pinning to the parent commit `c455cc3170d68f05b4614c41883a7d417d1c16e0` has no issues when building the derivation.

~Nevermind, seems like `911aa1440f40405f13f9252e2eb8ffc12f269090` is fine too, seems like I am grasping at straws right now.~

Retested with a clean cache again, and that seems to point that `911aa1440f40405f13f9252e2eb8ffc12f269090` is the cause per the initial comment. I thought it was not working but turns out it was reusing the cached source left from a previous run.
