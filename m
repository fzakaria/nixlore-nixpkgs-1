From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 13:38:50 +0000
Message-ID: <350736.c2435326515@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2435326515
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuilds are from the fact that I do `openjfx ? …default…` to support the existing pattern of overriding `openjfx`, but of course `openjfx` is an existing alias and that results in the default never being used. Thinking about what to do here to hopefully maintain interface compatibility without compromising the ability to move OpenJDK into `by-name`. It may be that the best option is to break `by-name` compatibility for now and batch interface‐breaking changes when doing further refactors. Or just fix the few in‐tree users and accept a minor breaking change to the interface; there’s already technically some slight differences (e.g. the `openjdk21-bootstrap` argument is gone). Open to thoughts here.
