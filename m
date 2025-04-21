From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Mon, 21 Apr 2025 21:35:25 +0000
Message-ID: <400649.c2819552571@nixpkgs.nixlore.dev>
In-Reply-To: <400649@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#issuecomment-2819552571
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite.

I attempted to fix --add-flags in the other PR (and found a solution) but it wasnt meant to be.

But this does help with that!

This does make `makeBinaryWrapper` more useful. It does fix a major issue, that issue being it wasnt possible to pass an argument that contained a quoted string with a space in it using `--add-flags`

It does this by allowing you to pass single arguments, which are guaranteed to be grouped as single arguments.

It doesnt fix all the issues, nor make them interchangeable, and they arent necessarily meant to be, although I do think consistency should be something to think about regardless, but it does fix at least some of the issues!

See the other PR for why it isnt just fixing --add-flags to work correctly. I'm still of the opinion that it should be fixed, but the problem space was quite thoroughly explored and the required solution was 100 lines of bash tokenizer unless someone finds a better way, so I understand why others are of the opinion that it should be left as is to avoid breaking changes.
