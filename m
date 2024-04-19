From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 19 Apr 2024 17:45:33 +0000
Message-ID: <290684.c2067030886@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-2067030886
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just thought it was interesting that sandboxProfile can seemingly bypass allowed-impure-host-deps. I guess that's a darwin-specific limitation.

`sandboxProfile` is lower level than `__impureHostDeps`. It’s raw Scheme that’s included in the profile passed to `sandbox-exec` with no checks done to it beyond what `sandbox-exec` does. That’s probably why it’s only allowed in relaxed mode.
