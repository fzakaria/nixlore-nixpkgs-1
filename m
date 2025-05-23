From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Fri, 23 May 2025 14:41:10 +0000
Message-ID: <410179.c2904665144@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2904665144
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I accept that overriding with `null` is often a useful way to disable dependencies that don’t have explicit feature flags, but I do not think that making it work better with feature flags conditioned on availability is worth the inconsistency and problems caused by this change. Packages can instead expose the relevant feature flags as arguments that default to the `lib.meta.availableOn` check or, if they want to keep an “override the dependency to `null`” interface, insert an explicit `pkg != null && …` check.

Another option for overrides of packages that perform `lib.meta.availableOn` checks would be to simply pass a dummy package that is explicitly not available on any platform. That requires no change to the packages themselves. We could even ship a pre‐made convenience one for this purpose.
