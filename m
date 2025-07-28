From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 13:42:18 +0000
Message-ID: <418255.c3127308256@nixpkgs.nixlore.dev>
In-Reply-To: <418255@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#issuecomment-3127308256
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, no more inf rec on musl. Required disabling `nspawn` for `systemdLibs`, and removing getent (its just used for checking the build configuration outside nspawn).

That said: the patches to make nspawn optional can be removed for systemd 258. Considering we will do a 25.05 staging next, there is no rush and https://github.com/NixOS/nixpkgs/pull/427968 should probably be merged first.
