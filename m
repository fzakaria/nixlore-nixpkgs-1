From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Fri, 11 Jul 2025 12:04:49 +0000
Message-ID: <419255.c3062035440@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3062035440
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I haven’t had time to read the whole thread (sorry), but just to belatedly reply to

> So my plan currently is to just build an `importLock` functionality, no custom fetcher using a hash.

We unfortunately can’t import locks from fetched sources because that would be IFD (import‐from‐derivation – a misleading term for “evaluation depending on the contents of derivation outputs”), and in general people aren’t too happy about having to vendor lock files in Nixpkgs to work around this (https://github.com/NixOS/nixpkgs/issues/327064). So I’m not sure what the current state of things is, but I would suggest prioritizing a hash‐based fetcher, as it’s likely what we’d want to use for most packages that have lock files checked in upstream.
