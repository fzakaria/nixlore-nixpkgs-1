From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: fix and enable strictDeps
Date: Mon, 28 Apr 2025 13:19:39 +0000
Message-ID: <402461.c2835220702@nixpkgs.nixlore.dev>
In-Reply-To: <402461@nixpkgs.nixlore.dev>
References: <402461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402461#issuecomment-2835220702
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. At runtime we must use the host nodejs (in `buildInputs`), at build time we must use the builder nodejs (in `nativeBuildInputs`).
(By default (strictDeps = false), both lists are merged for native builds.)
