From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Passwordless user sudo broken
Date: Thu, 24 Apr 2025 19:09:36 +0000
Message-ID: <380625.c2828614609@nixpkgs.nixlore.dev>
In-Reply-To: <380625@nixpkgs.nixlore.dev>
References: <380625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380625#issuecomment-2828614609
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix, I ran into this too. I also have systems with `security.sudo.wheelNeedsPassword = false;` which partially bypasses this problem.

It seems the documentation note for the `allowNullPassword` option "Note that regardless of what the pam_unix documentation says, accounts with hashed empty passwords are always allowed to log in." is incorrect now.

I wonder if it's possible to have a global option in the pam module so there doesn't need to be this peculiar hack to override the default.
