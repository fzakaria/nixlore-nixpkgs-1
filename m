From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Refactor update.sh to decrease manual work burden
Date: Mon, 17 Mar 2025 16:46:54 +0000
Message-ID: <387535.c2730207039@nixpkgs.nixlore.dev>
In-Reply-To: <387535@nixpkgs.nixlore.dev>
References: <387535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387535#issuecomment-2730207039
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> Been unable to get updater to work on my desktop or macbook. Not seeing the version file get detected.

My oversight. It needs `versions.json` and `sources.json` in the CWD. Added a one liner to change the the working directory, so it can be executed from anywhere.

The other option is to resolve the absolute path to JSON files, but given this is a maintainer script, I opted for a minimal change and assumption of NIX_BUILD_SHELL isn't overriden in such a way to break fairly basic CWD changing pattern.
