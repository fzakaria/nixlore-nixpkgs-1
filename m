From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Sat, 05 Oct 2024 06:36:56 +0000
Message-ID: <339384.c2394951116@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2394951116
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of fixing bitwarden's native messaging host installer, maybe we should use nix's firefox packages' `nativeMessagingHosts` argument? 
> this seems like the method that other packages, like `plasma-browser-integration` and other password managers use for this, and could simplify the discussion above.

Thanks, I was not aware of this, however I still don't feel that that's a good enough solution because:
- It would not work for those who don't use / don't want to use the firefox nixos module
- It would not work for other supported browsers (like edge), some of which don't have nixos modules
- The autostart setting within bitwarden-desktop would still be broken (the fix applies to both).

I'm still willing to be convinced but I'd argue that a solution like the current one is still optimal.

(we could consider also copying the native messaging file to `$out/lib/mozilla/native-messaging-hosts` for the firefox module to work as well; this would likely just require 1 more awk command)

@amarshall 	I'd like to get this merged when possible, what are your thoughts? Are you ok enough with the current find/replace or rather switch to a git patch and substituteAllInPlace, or @huantianad's idea, or something else completely?
