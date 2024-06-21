From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Fri, 21 Jun 2024 16:57:19 +0000
Message-ID: <318777.c2183110549@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-2183110549
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It took me some time to fix this for something that shoudn't break on an update

Well, but the point is, that this **should** break. Otherwise you have silent corruption.

If we can find a way to do this conditionally only on an upgrade, that would be ok. But doing a REINDEX on **every** start of the database is not.
