From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableStrictShellChecks` breaks Renovate tests
Date: Sun, 12 Jan 2025 13:37:54 +0000
Message-ID: <373166.c2585738918@nixpkgs.nixlore.dev>
In-Reply-To: <373166@nixpkgs.nixlore.dev>
References: <373166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373166#issuecomment-2585738918
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot fails because of the test instrumentation sourcing /etc/profile. Enabling strict checks sets Bash's `nounset` option, which fails fatally for most profile scripts currently.

Edit: See #349579 for a workaround
