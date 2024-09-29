From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchFromGitHub` with `fetchSubmodules` have issues with HTTPS when using an alternate nix store
Date: Sun, 29 Sep 2024 16:34:54 +0000
Message-ID: <345226.c2381419373@nixpkgs.nixlore.dev>
In-Reply-To: <345226@nixpkgs.nixlore.dev>
References: <345226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345226#issuecomment-2381419373
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After hours of attempting to override fetchgit and several amateur hour moments, I can confirm that `NIX_SSL_CERT_FILE` set within  `nixos/nix:2.23.3` is the culprit. 

Specifically, `NIX_SSL_CERT_FILE` gets inherited by `nix build ...` and because it still points to the original nix store within my chroot-ed store build, the file essentially does not exists (broken symlink) and the config gets propagated towards the various fetchers which breaks `fetchgit` in my case.

~A file existence check (in both symlinks and non symlinks conditions) should work but not too sure where is appropriate for this check.~

EDIT: Just saw @lukegb 's proposed fix, really appreciate it!
