From: "fabian-thomas" <fabian-thomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Wed, 11 Dec 2024 12:20:44 +0000
Message-ID: <361006.c2535841610@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2535841610
X-GitHub-Login: fabian-thomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same behavior. After I upgraded my nixos-24.05 system to nixos-24.11, paperless-ngx wouldn't build anymore. I then disabled that service and switched to 24.11. Today I tried if I could simply use the 24.05 paperless-ngx package via `services.paperless.pkg`. Switching to that configuration made my entire system unusable because apparenlty also the 24.05 paperless-ngx opens too many files.

From that I can imagine two sources of this issue:
- Either nixos-24.11 changed the default file limits somehow that now paperless always triggers the limit (during build and in normal service).
- or, what I find more probable, paperless triggers some weird behavior in some system package. Pretty sure not kernel because I think that I couldnt build the 24.11 paperless-ngx even on the old 24.05 kernel.
- In particular, this means that if there is a bug in the paperless package, the bug was there in 24.05 already but only surfaced now. 

I hope that helps somehow in finding the root cause.
