From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton9-22 -> GE-Proton9-23
Date: Sat, 18 Jan 2025 22:45:23 +0000
Message-ID: <374867.c2600237302@nixpkgs.nixlore.dev>
In-Reply-To: <374867@nixpkgs.nixlore.dev>
References: <374867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374867#issuecomment-2600237302
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proton is not meant to be run directly from the shell, thats also why its not placed in `$out` but in `$steamcompat` output.
The derivation leaves a file at `$out` to mention that, tho due to that its not nix-shell'able.
It was a pattern suggested when the first proton runtime (and the module for steam was extended), to kind of make people aware how it should be installed and avoid that people try to add it to `environment.systemPackages`.

We could in theory also just add a shellscript, that prints that hint out, then nix-shell would not die on it.
But that is actually not related to the version bump.
