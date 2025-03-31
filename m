From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 20:05:12 +0000
Message-ID: <393359.c2767275839@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767275839
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco See the PR https://github.com/NixOS/nixpkgs/pull/394957 that I linked. We're giving up on the vendoring / auto-keep in sync aspect, so we are fully free to make adjustments we need to better fix Nixpkg's idioms. For example, we can simply delete all the fileset stuff.

However, where we do want the line that it *should* be a package set and not a single package. This is motivated on accepted RFCs about layering alone. (I am not trying to justify that with build times, nix/nixpkgs file syncing, or any other such things.)

Nixpkgs has many other `makeScopeWithSplicing` package sets, and I am confident that with https://github.com/NixOS/nixpkgs/pull/394957 and follow-ups, we can arrive at something that is palatable for everyone.
