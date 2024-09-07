From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: workaround for duplicate grammars
Date: Sat, 07 Sep 2024 21:27:11 +0000
Message-ID: <339589.c2336456792@nixpkgs.nixlore.dev>
In-Reply-To: <339589@nixpkgs.nixlore.dev>
References: <339589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339589#issuecomment-2336456792
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesnt look like it. Looks more like one of the two things pointed out in this thread:

https://github.com/NixOS/nixpkgs/issues/332580

Try not lazy loading treesitter and/or making sure your parsers are in the RTP BEFORE the builtin `lib/parsers`. youre getting collisions with the nvim builtin grammars. It looks exactly like the error I get from using lazy.nvim without a wrapper that does the RTP reset properly on nix
