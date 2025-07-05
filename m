From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbar: init at 0-unstable-2026-08-12
Date: Sat, 05 Jul 2025 01:52:56 +0000
Message-ID: <422396.c3037665043@nixpkgs.nixlore.dev>
In-Reply-To: <422396@nixpkgs.nixlore.dev>
References: <422396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422396#issuecomment-3037665043
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FedericoSchonborn Do you have any idea on how to get `sysbar` to load default configs at `$out/share/`? Thanks!

The configuration file paths are hardcoded:

https://github.com/System64fumo/sysbar/blob/7040925b06617aabd9f8837fd4f9370bd45ae4c8/src/main.cpp#L37-L55

You'll need to make a patch or submit a PR upstream.

There's usually a `prefix` variable in `Makefile` (see [GNU Makefile conventions](https://www.gnu.org/prep/standards/html_node/Directory-Variables.html)) that allows customizing the install path.

(There are more hardcoded paths, [searching for `usr`](https://github.com/search?q=repo%3ASystem64fumo%2Fsysbar%20usr&type=code) shows that styles and events are taken from `/usr` too.)
