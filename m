From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Fri, 21 Jun 2024 17:11:49 +0000
Message-ID: <318777.c2183132140@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-2183132140
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already explained why that's a bad idea and it was outlined why that's happening.

> It took me some time to fix this for something that shoudn't break on an update

The reason why it breaks instead of giving just a warning is because of ensureDatabases which does a `CREATE DATABASE` on every startup of postgresql. It's btw the second time this whole ensure* antipattern is causing major headaches[1] on NixOS releases.

Anyways, there are ideas on how to properly tackle state management for postgresql[2]. As you can see re. the solutions proposed, there's no reasonable way to solve this with the current implementation which is one sign of it being an antipattern.

[1] https://github.com/NixOS/nixpkgs/pull/266270
[2] https://github.com/NixOS/nixpkgs/issues/206467 as a start
