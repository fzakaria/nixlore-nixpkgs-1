From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests/acme: check consistent account hash
Date: Mon, 10 Jun 2024 09:47:41 +0000
Message-ID: <286999.c2157874160@nixpkgs.nixlore.dev>
In-Reply-To: <286999@nixpkgs.nixlore.dev>
References: <286999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286999#issuecomment-2157874160
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man No, that won't be sufficient. I don' just want to check for the behaviour that setting the option to `null` gets me a different account, but I need to verify that the hash itself does not change over time. Because a change in account data will trigger a re-registration, this is what matters. So hardcoding the 2nd hash as well is mandated here.

I guess I'll open a follow-up PR then with the additional test case.
