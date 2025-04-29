From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Tue, 29 Apr 2025 07:14:32 +0000
Message-ID: <399356.c2837733575@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2837733575
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the wrapType2 / extract combination is a bit of a footgun.

If you specify a postExtract for the extract invocation, the wrapType2 invocation will extract the src again, without respecting the postExtract. In my opinion the correct fix would be to make it unnecessary to use both `wrapType2` and `extract` in the same derivation, but that is a bit tricky.
