From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Sun, 18 May 2025 14:26:09 +0000
Message-ID: <404758.c2889020608@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2889020608
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplest solution would be to simply throw an error if the spelling does not match exactly what is in the list in glibc. Which is what the glibc error that gets printed in the build log already does.

Currently it's confusing because nix goes ahead and *changes* the list by adding the `/UTF-8` behind the user's back so you get errors about double `/UTF-8` suffixes or complete nonsense locales that don't exist in the nixos configuration nor in the glibc list.
