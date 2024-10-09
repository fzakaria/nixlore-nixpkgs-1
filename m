From: "joshuakb2" <joshuakb2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: use ssh instead of rsh.
Date: Wed, 09 Oct 2024 03:48:15 +0000
Message-ID: <347374.c2401211931@nixpkgs.nixlore.dev>
In-Reply-To: <347374@nixpkgs.nixlore.dev>
References: <347374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347374#issuecomment-2401211931
X-GitHub-Login: joshuakb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildInputs?

Yes, it seems that if `configure` doesn't find an `ssh` executable in `$PATH` during the build, the built cvs executable won't even try to use `ssh` even though that's the intended behavior according to the release notes, and it's the behavior on every other Linux distro I've used.

However, it occurs to me now that maybe `configure` can't tell the difference between a real `ssh` executable and a fake `ssh` executable that exists only during the configuration step. The `cvs` executable seems to run whatever `ssh` is in the environment at runtime anyway. So maybe there's no need to depend on the real `openssh` package to fix this.
