From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 13 Oct 2024 16:32:56 +0000
Message-ID: <346886.c2409042540@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2409042540
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason we can't put a while loop guard clause in the generated script to check if the connection is read only?

As I mentioned above, this will delay the unit being ready and thus also any other unit with an `After=postgresql.service` set. Also, I'm not sure how this interacts with timeouts. Hence the question.
