From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: fails due to permission denied
Date: Thu, 15 May 2025 08:34:39 +0000
Message-ID: <405066.c2883021593@nixpkgs.nixlore.dev>
In-Reply-To: <405066@nixpkgs.nixlore.dev>
References: <405066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405066#issuecomment-2883021593
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this after upgrading to macOS Sequoia 15.4.

It looks like with nixpkgs flutter, the `Flutter.framework/Flutter` file is getting copied into the build directory with `.r-xr-xr-x` permissions, probably because it's copied from the nix store (?).

In contrast, the same file with standard flutter shows up with `.rwxr-xr-x` permissions.

With nixpkgs flutter, `codesign` is then failing to sign the .framework because it doesn't have write permissions.
