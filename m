From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadzinho: init at 0.4.1
Date: Sun, 29 Oct 2023 21:47:38 +0000
Message-ID: <264056.r1703041668@nixpkgs.nixlore.dev>
In-Reply-To: <264056@nixpkgs.nixlore.dev>
References: <264056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264056#pullrequestreview-1703041668
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cadzinho vendors SQLite 3.38.2. Perhaups it should be replaced with the nixpkgs package (we usually try to avoid vendored dependencies, but I'm not sure about SQLite specifically).

`/usr/share/fonts` is referenced in `src/util.c`: https://github.com/zecruel/CadZinho/blob/ee287d0c99c17b8f9e8527570989e6c0c0b79f55/src/util.c#L585-L609
That will not work on NixOS. Not sure how important this is for the application.
