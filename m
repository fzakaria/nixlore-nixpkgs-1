From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 26 Mar 2025 02:08:00 +0000
Message-ID: <392426.c2753058112@nixpkgs.nixlore.dev>
In-Reply-To: <392426@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#issuecomment-2753058112
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`versionCheckHook` wasn’t working properly because I was calling the `(pre|post)Check` instead of `(pre|post)InstallCheck` hooks in `installCheckPhase`.

`versionCheckHook` is a sanity check that makes sure the intended package version is found in the output of `--version`. Otherwise, if you forget to update a hash, Nix may silently keep using an old version, assuming it already has the source code with that hash and doesn’t need to fetch it again.

Fixed now
