From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptpad: missing coreutils
Date: Tue, 20 May 2025 07:06:53 +0000
Message-ID: <408753.c2893206823@nixpkgs.nixlore.dev>
In-Reply-To: <408753@nixpkgs.nixlore.dev>
References: <408753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408753#issuecomment-2893206823
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, I have ln in my path. But the service is inside systemd, so it should be broken for everyone, right?

It works in nixosTests.cryptpad (and my server), so I'm not sure honestly...
Actually looking at the service file there's coreutils explicitly in my path here, but I'm not setting it anywhere in the nixos module, so I don't know what changed...
It's better to be explicit about paths anyway, but I'm worried cryptpad also might run some command without path that didn't get substituted into an absolute path during build, so it'd be nice to figure out if some other problem shows up.

> The resource from “https://example.com/common/onlyoffice/dist/x2t/x2t.js?ver=2024.9.0-1747639749265” was blocked due to MIME type (“text/html”) mismatch (X-Content-Type-Options: nosniff).

I could reproduce a similar error on stable, that URL is actually a 404 error...
common/onlyoffice/dist/x2t/x2t.js is missing in 2024.9, but it looks like it's here in 2024.12, so we probably ought to update the package in stable... Either way I *think* this particular error will work if you upgrade, let me know how it goes.
