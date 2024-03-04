From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] goimapnotify: 2.3.9 -> 2.3.11
Date: Mon, 04 Mar 2024 23:23:17 +0000
Message-ID: <290567.c1977641998@nixpkgs.nixlore.dev>
In-Reply-To: <290567@nixpkgs.nixlore.dev>
References: <290567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290567#issuecomment-1977641998
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How critical is this bug?

Not much, it is related to the configuration file. One of the keys "tlsOptions" was wrong, and the program was expecting "tlsOption" instead of the documented "tlsOptions".

Furthermore the mentioned feature is the support for STARTTLS, that is required by some services such as protonmail-bridge. All the code changes (the bug fix and the feature) are simple (just a few LOC changed and added) and are backwards compatible, so I believe they are compatible with the backport rules. However, this is only my second backport, so if you think those changes should wait for the next release, just tell.

Thanks for the feedback.
