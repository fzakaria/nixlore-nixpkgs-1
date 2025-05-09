From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add complex text support via libraqm
Date: Fri, 09 May 2025 08:06:57 +0000
Message-ID: <398867.c2865574507@nixpkgs.nixlore.dev>
In-Reply-To: <398867@nixpkgs.nixlore.dev>
References: <398867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398867#issuecomment-2865574507
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks a few NixOS tests, because ImageMagick is built without FreeType2 support, but libraqm depends on FreeType2.
https://hydra.nixos.org/build/296912670/nixlog/1

(edited below)

having a second look at the derivation we should only put in an assert to make consumers aware that libroqm also needs disabling if freetype is excluded
