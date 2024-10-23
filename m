From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Wed, 23 Oct 2024 16:33:50 +0000
Message-ID: <350736.c2432809213@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2432809213
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it is set up now allows doing e.g. `uv run nixpkgs-openjdk-updater …` to test it and using a standard `buildPythonApplication`. Given the existing `by-name` constraints requiring a full‐blown package, the only real boilerplate is a couple nested directories. I would prefer to stick with what Python tooling does rather than making sacrifices on the development and testing front in the absence of a strongly compelling reason to the contrary.

A bigger problem is that `nixpkgs-vet` isn’t happy with my interpolated JSON path. I might have to move things back to one big JSON file and eat the annoying merge conflicts that might result from updates.
