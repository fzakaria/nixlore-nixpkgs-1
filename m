From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EOL package removal for nodejs-16_x causes hard failures without deprecation path
Date: Sun, 05 Jan 2025 05:53:25 +0000
Message-ID: <357971.c2571512397@nixpkgs.nixlore.dev>
In-Reply-To: <357971@nixpkgs.nixlore.dev>
References: <357971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357971#issuecomment-2571512397
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The listed maintainer for nodejs is @aduh95.

I'm not a nodejs person, but this ticket feels excessive to me:
- nodejs announces upstream EOLs, so removal from unstable nixpkgs shouldn't be surprising (and you could use stable nixpkgs to somewhat reduce this friction; we have it even for darwin)
- you specified `nodejs-16_x`, so silent automatic upgrade to a different nodejs branch seems worse than a throw.  You could use `nodejs` (without version spec) to get auto-upgraded regularly, **if** that's what you want.
- as for the throw message, I don't think people would read it like "nixpkgs removed all nodejs"
