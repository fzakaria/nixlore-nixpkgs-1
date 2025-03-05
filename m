From: "faho" <faho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishMinimal: init at 4.0.0
Date: Wed, 05 Mar 2025 10:02:25 +0000
Message-ID: <387070.c2700435274@nixpkgs.nixlore.dev>
In-Reply-To: <387070@nixpkgs.nixlore.dev>
References: <387070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387070#issuecomment-2700435274
X-GitHub-Login: faho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the full list of what won't work without python:

- the test suite (this is obviously a build-time thing)
- generating the documentation (again, build-time)
- completion script generation - this is less useful than many assume, most completions you'd use are hand-written
- the webconfig tool (the `fish_config` CLI works)
- some completion scripts use python (if available - it's a bug if it errors), mostly for json-handling
  Some of these have an alternative path using jq, but python is typically preferred because it's faster.
  If neither tool is installed, these completions (meson, cargo, gio, npm, bower, composer, yarn) won't be as smart.

Overall, it's probably fine for a constrained environment.
