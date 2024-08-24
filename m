From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Sat, 24 Aug 2024 23:25:43 +0000
Message-ID: <334243.c2308572647@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2308572647
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bmanuel you need to fork it and patch the dependency of the project to point it to you git repo (I don't think it's wise to upload it to crates.io). At the time of writing rust does not implement any patch that uses diff file for patching a crate.

Using git tho adds a little bit of pain to make it work because you will need to include the patch + the cargo.lock + the output hash of the new dependency. You can take a look a this: https://github.com/alexandru0-dev/kanata-flake/tree/main/kanata
(this is a flake for a patch to kanata + driverkit dependency that uses features flags)
