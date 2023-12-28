From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Thu, 28 Dec 2023 18:24:13 +0000
Message-ID: <277255.c1871399036@nixpkgs.nixlore.dev>
In-Reply-To: <277255@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#issuecomment-1871399036
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to place unpacked files in `opt/OutFox/`, with a symlink in `bin/` pointing to the binary at `opt/OutFox/OutFox`. Before this force-push all the files and folders distributed alongside the binary were dumped into `bin/`, which would pollute `/run/current-system/sw/bin/` or `~/.nix-profile/bin/` when installed.

Is this an acceptable location for these files to reside within the derivation, or is a different folder (`share`?) more idiomatic?

EDIT: I looked into how the Stepmania derivation works, and it drops a `stepmania-5.1` folder at the root of the output, which then gets linked into `/run/current-system/sw/` if installed by NixOS.
