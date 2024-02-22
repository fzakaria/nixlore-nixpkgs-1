From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebang` gives wrong results for `env -S`
Date: Thu, 22 Feb 2024 03:17:24 +0000
Message-ID: <286626.c1958582898@nixpkgs.nixlore.dev>
In-Reply-To: <286626@nixpkgs.nixlore.dev>
References: <286626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286626#issuecomment-1958582898
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized it should be `buildInputs` instead of `runtimeInputs` isn't it? The `runtimeInputs` one seems to be specific to `writeShell*` which doesn't apply to stdenv, and correcting that gives the expected result.

But then the problem becomes that `patchShebang` doesn't give a warning against missing interpreter, which is very confusing in cases like this.

EDIT: The first Bash scenario is still wrong.
