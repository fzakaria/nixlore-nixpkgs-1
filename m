From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Mon, 06 May 2024 09:15:37 +0000
Message-ID: <307683.c2095528844@nixpkgs.nixlore.dev>
In-Reply-To: <307683@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#issuecomment-2095528844
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `csh` (C shell) was used for some scripting. The package itself is not available in nixpkgs. The closest we have is `tcsh` which is

> An enhanced, but completely compatible version of the Berkeley UNIX C shell (csh)

adding `tcsh` alone doesn't do the trick so I added a small extra derivation via `runCommand` which just puts the `tcsh` in another path and renames it to `csh`. It might be a good idea to provide the `tcsh` binary under this alternative name with the package in the first place.

Anyways. After adding this and a few other deps (which showed up in cmake errors) it should compile now under version 5.4.
