From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lgogdownloader: disable GUI by default and enable build on darwin
Date: Tue, 29 Apr 2025 18:57:45 +0000
Message-ID: <396299.c2839912728@nixpkgs.nixlore.dev>
In-Reply-To: <396299@nixpkgs.nixlore.dev>
References: <396299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396299#issuecomment-2839912728
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for `lgogdownloader` not being able to build without `sandbox = relaxed` is in the Qt5 libraries:

https://github.com/NixOS/nixpkgs/blob/3701dbcbc421a382eb884506120fc2240b026ee4/pkgs/development/libraries/qt-5/modules/qtbase.nix#L193-L195

If `enableGui = false` the package can be built with `sandbox = true`.
