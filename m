From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 16:30:27 +0000
Message-ID: <351158.c2640341520@nixpkgs.nixlore.dev>
In-Reply-To: <351158@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#issuecomment-2640341520
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant The most important thing is that there is an error, to stop silently accepting wrong state versions. The actual error message should of course be helpful, but with the heavily redundant documentation existing already, the option type error might work fine for most people.

In theory, I would prefer if the module system could handle this, but I don't see a way to generate a better per-option error message, other than abusing the description, and that leads to awkward formatting. And changing the module system is incredibly out-of-scope and would delay this by another few years.

If you don't think this PR is too complex, I'd rather keep the stricter version check. **What do you think of combining our PRs to have an assertion with a good error message, but with the strict version checking of this PR?**

There would no longer be an option type, and we would have to decide where the version checking function should live (inline in the assertion would be very ugly, so probably a let-in at the beginning?).
