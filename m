From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 18 Jul 2025 23:32:18 +0000
Message-ID: <395534.c3091250094@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#issuecomment-3091250094
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, yeah, I totally missed the explicit `electron` dependency here. Very cool that it works. I think we should probably check with upstream whether they consider this a reasonable configuration to ship the thing in, though. I think there might still be some issues with the Flashes, and Electron updates often break things even when they’re not going half a decade at once.

A few additional thoughts:
* Do we need explicit `gtk3` etc. dependencies if we’re using our Electron package?
* `gpl3` is deprecated, it should be `gpl3Only` or `gpl3Plus`. But IIRC the collection also includes some non‐Free fonts and so on, so we should probably mark it as `unfree` anyway.
* `leaveDotGit` is bad for reproducibility, can we get rid of it?
* What’s PhantomJS used for? It’s EOL and I *believe* it also ships a web browser engine, so… that might also be a problem. (I suspect there may be fractal CVEs here from pinning old versions of dependencies to keep them working with the old Electron.)
