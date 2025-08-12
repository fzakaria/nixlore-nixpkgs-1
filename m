From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: importNpmLock config hook fails because "cache mode is 'only-if-cached' but no cached response is available"
Date: Tue, 12 Aug 2025 14:48:19 +0000
Message-ID: <408720.c3179677715@nixpkgs.nixlore.dev>
In-Reply-To: <408720@nixpkgs.nixlore.dev>
References: <408720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408720#issuecomment-3179677715
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sometimes an issue, but even if all packages have the resolved and integrity info, `buildNpmPackage` can still fail. I've added a CI job to the upstream authentik project that ensures that those a present, but I still have to manually build a fixed output derivation for its dependencies because of this issue.
