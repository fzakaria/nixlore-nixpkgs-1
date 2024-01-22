From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stirling PDF
Date: Mon, 22 Jan 2024 23:45:26 +0000
Message-ID: <282169.c1905034605@nixpkgs.nixlore.dev>
In-Reply-To: <282169@nixpkgs.nixlore.dev>
References: <282169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282169#issuecomment-1905034605
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I have pretty much succeeded in packaging it, and it seemed to run fine. Just forgot about it a little.
The only issue with the package currently is that jar files are created non-deterministically by default (timestamps are not set to a fixed time). After using the fixup hook made for this situation (unzip and rezip the jar file) springboot doesn't recognise its files anymore, which is really weird. So it stayed non-deterministic.

So I have two options: A) use the non-deterministic package or B) use the prebuilt jar from GitHub.

The latter one is much less complex to work with.
