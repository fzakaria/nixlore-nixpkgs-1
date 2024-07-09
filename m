From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: deprecate sha256 attribute in fetchers in favor of hash = "<SRI hash>"
Date: Tue, 09 Jul 2024 17:13:17 +0000
Message-ID: <325892.c2218258838@nixpkgs.nixlore.dev>
In-Reply-To: <325892@nixpkgs.nixlore.dev>
References: <325892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325892#issuecomment-2218258838
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, discussing strategy: should we remove the usages first for a given fetcher, before we add the warnings?

Yes, otherwise ofBorg will fail?

> I will try to come up with a more robust script that only touches one fetcher at a time.

I'm adding one more grep like `grep -rl "fetchFromBitbucket" . | xargs grep -r 'sha256 = ' | while IFS= read -r line; do` and it turned out well. But update script is indeed a problem and it is not within the scope of our scan.
