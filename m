From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnomeExtensions.flypie
Date: Wed, 13 Dec 2023 17:28:17 +0000
Message-ID: <273655.c1854414665@nixpkgs.nixlore.dev>
In-Reply-To: <273655@nixpkgs.nixlore.dev>
References: <273655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273655#issuecomment-1854414665
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like FlyPie was disabled due to #118612:

https://github.com/NixOS/nixpkgs/blob/b0e130d3daacc9dc69588a57a09e37ffa5cf6a06/pkgs/desktops/gnome/extensions/extensionRenames.nix#L113-L114

The files containing unicode characters in their names were removed in https://github.com/Schneegans/Fly-Pie/commit/66e43312496f50a3279ff812cf70d8d078db8369 anyway (and #118612 was fixed in #176253), and from a quick test locally it seems like `gnomePackages.flypie` builds fine now.
