From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: Biometric login not supported
Date: Wed, 17 Dec 2025 21:43:16 +0000
Message-ID: <371479.c3667325694@nixpkgs.nixlore.dev>
In-Reply-To: <371479@nixpkgs.nixlore.dev>
References: <371479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371479#issuecomment-3667325694
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The current package's version is `2025.12.0`
https://github.com/NixOS/nixpkgs/blob/9adacfadc65e09dc31fb40fcf91f5a244ef6680f/pkgs/by-name/bi/bitwarden-desktop/package.nix#L37

It applies a patch related to biometric
https://github.com/NixOS/nixpkgs/blob/9adacfadc65e09dc31fb40fcf91f5a244ef6680f/pkgs/by-name/bi/bitwarden-desktop/package.nix#L48

The patch hardcode a verification in the file `apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts` on line `115`
https://github.com/NixOS/nixpkgs/blob/9adacfadc65e09dc31fb40fcf91f5a244ef6680f/pkgs/by-name/bi/bitwarden-desktop/dont-auto-setup-biometrics.patch#L5

In Bitwarden source, at the specified release version, in the specified file, at line 115, there is something not related
https://github.com/bitwarden/clients/blob/desktop-v2025.12.0/apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts#L115

The line that should be changed is lower in the file, near the line `151`
https://github.com/bitwarden/clients/blob/desktop-v2025.12.0/apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts#L151

I don't know how to generate a patch file

@amarshall you are the maintainer, could you update the patch please ?
