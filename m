From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minion: init at 3.0.12
Date: Mon, 28 Oct 2024 16:58:32 +0000
Message-ID: <350303.c2442136608@nixpkgs.nixlore.dev>
In-Reply-To: <350303@nixpkgs.nixlore.dev>
References: <350303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350303#issuecomment-2442136608
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out openjdk isn't actually a package, but an basically an [alias](https://github.com/NixOS/nixpkgs/blob/e87b505f5121ae4cd00f3c70987b690b737fc2b3/pkgs/top-level/java-packages.nix#L56) that on linux evaluates to a normal build of openjdk but on darwin it realizes as zulu package, which doesn't support overwriting the openjfx version at build time. This resulted in the eval fails we've been getting. I'm sure there is a way around that, or maybe the overwrite isn't even needed on those builds, but in absence of any apple hardware I can't really test it so I've had to disable darwin support for now.
