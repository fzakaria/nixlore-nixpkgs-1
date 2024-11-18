From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 18 Nov 2024 18:24:49 +0000
Message-ID: <354543.c2483804925@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2483804925
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, updating individual fonts "seriously separately" is not so appealing, since `diff` outputs of the upstream `SHA-256.txt` show that there is almost nothing in common between, say, 3.2.1 and 3.3.0.

BTW now that you've led me to be aware of this file, what do you think of the idea of simply vendoring both files - upstream's release `SHA-256.txt`, and `fonts.json`, and with pure Nix, generate the derivations? This way our disagreements regarding the update script will become minimal, and we'd use Nix as maximally as possible, and the update script could be a simple bash script grabbing the latest release's `SHA-256.txt` file and `fonts.json`. Nix is classically capable of translating upstream's licenses to attributes in `lib.licenses` and prepending the `Nerd font: ` prefix to the descriptions.
