From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Mon, 16 Sep 2024 11:42:02 +0000
Message-ID: <341915.c2352683058@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2352683058
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about softwares like aegisub, that are BSD but link with GPL libs?

If it's a derivative work, it needs to be licensed under the GPL's terms. Most BSD licenses are "GPL-compatible" though, so that's usually trivially possible but IIRC there was a weird BSD license variant that was incompatible.

Whether linking is a derivative work is a hotly debated topic and currently unclear but there are good indications that it is and that's been how the GPL has been commonly interpreted to the point where that may even be a consideration for a court deciding on this.

> I would suggest something like a passthru that installs licenses in a dedicated directory, say `/nix/store/licenses/`, to not affect the current Nix Store.

I don't see why that'd be necessary. Packages usually install their license into their `share/` directory. A bunch of our packages already do this by default, no action required.
