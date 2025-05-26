From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Mon, 26 May 2025 16:25:44 +0000
Message-ID: <385143.c2910220420@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2910220420
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Thank you for your message, but I still don't understand what is a footgun in this PR. I literally myself did the worst possible thing (desyncing python versions without even containers, one even using an overlay), and nothing broke for 4 months. The footgun-y issues are entirely theoretical, and I have yet to see even one come to light in practice.

I think what detractors are missing is that desyncs are bound to at most 2 weeks of desynchronization by default, and packages basically never change that much in such a short amount of time in practice. Using it as a footgun would be like writing a systemd service that exposes `sudo sh` on an unauthenticated TCP port, and then coming to complain that nixos let one do that.

I still strongly believe that all the warnings added in the doc are basically meaningless, because there are no issues with the thing in the first place. I added them upon request because there are indeed *theoretical* issues, but these issues are much more theoretical than the docs in this PR claim.

@roberth I think I understand your comment, and it is indeed a drawback I hadn't considered; probably the worst one listed to date. OTOH I don't really believe in improving nixpkgs' processes seeing how things have (not) changed over the past few years, but… :shrug: Thank you for the comment!

I just know I personally will be relying more and more on desyncs as time goes, considering how things went.
