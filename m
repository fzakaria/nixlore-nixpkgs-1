From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sun, 22 Oct 2023 18:55:23 +0000
Message-ID: <262188.c1774171255@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#issuecomment-1774171255
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion, the best solution is to modify the Nix derivation `/nix/store/<hash>-flutter-wrapped-sdk-links/`, instead of symlinking `bin/flutter` and `bin/dart`, make them a bash file that will serve the same purpose as a symlink.
This way `realpath` will stop at the correct SDK directory.

https://github.com/NixOS/nixpkgs/pull/262789 has done this for `flutter`. AFAIK `dart` does not really need such treatment as nothing attempts to use it to locate the Flutter SDK.
