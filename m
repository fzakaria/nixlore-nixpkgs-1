From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sat, 04 Nov 2023 16:53:22 +0000
Message-ID: <265375.c1793494389@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#issuecomment-1793494389
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm traveling so I can't test this, but how verbose is the error message if 'venvDir' is not set?

The error message is quite clear: "Error: `venvDir` must be set when using `editableInstallHook`."

> Also, if the user configures a shell hook, will this still run?

No, but this limitation is shared with the old `setuptoolsShellHook` and `venvShellHook` as well. A workaround is to change the `shellHook` to be specified as a `preShellHook` or `postShellHook` depending on whether the Python environment should be available for it. This does create a small annoyance because those hooks will not be run if `editableInstallHook` is not present.

Do you have an idea for better behavior? This should be a minimum viable demonstration, fortunately future improvements won't require world rebuilds.
