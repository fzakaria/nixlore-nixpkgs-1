From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Allow xwininfo to fail intermittently
Date: Wed, 28 Jan 2026 14:32:04 +0000
Message-ID: <402032.c3811650413@nixpkgs.nixlore.dev>
In-Reply-To: <402032@nixpkgs.nixlore.dev>
References: <402032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402032#issuecomment-3811650413
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Complete opposite.

`xwininfo` can sporadically fail (not return non-matching window titles, but error and return a bad return code) when *something* is going on with the X server, printing X protocol errors. When this happens. `wait_for_window` will immediately fail, since the error code gets propagated, leading to CI tests using `wait_for_window` being flaky.

This PR makes these sporadic failures non-critical, instead treating them as "text not found" and allowing further `xwininfo` runs to happen. If the string isn't found in window titles, then it'll instead keep looking for it and eventually timeout. As it should, because the window name isn't present in the session.
