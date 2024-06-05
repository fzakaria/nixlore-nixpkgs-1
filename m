From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Wed, 05 Jun 2024 14:39:32 +0000
Message-ID: <286124.c2150222255@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2150222255
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue I see with this is that it seems you want to list sessions from another users which seems a bit weird. In the past, I have written my own new bin scripts for a module that gets added to my ‘real user’ or system environment named like `service-resume` or `service-attach` or `service-admin` that just runs as a wrapper around `sudo 
-u serviceuser adbuco -a service-name` (which could also hold the env var, maybe be nice & echo out how to detach too). Personally I find this UX a bit nicer as abduco then becomes an implementation detail rather than a command one needs to know/remember--a power user of abduco might find it more annoying but I would venture many users wouldn’t care. But even a power user might still prefer the XDG expectation are met for general, non-systemd-service use cases.

Even still, if XDG vars aren’t set, why would abduco _not_ be falling thru to `$HOME` anyhow if you said the XDG variables don’t exist for systemd?

(Just to reiterate, I’m interested in knowing how this is best done like you for a similar use case I bet, but I have yet to get around to it)
