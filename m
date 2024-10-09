From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Wed, 09 Oct 2024 18:37:23 +0000
Message-ID: <347150.c2403020809@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-2403020809
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue i linked is one of KiCad not taking the decision of what mode a file should be in, and in copying it, maintaining the mode that was set by whatever packager installed the file
(which conflicts with Nix's read-only mode in the install site)

the issue here is that KiCad is trying to save app state in the footprint library (which with the stock libraries with Nix, are read-only)
instead of in `~/.config/kicad` or with the project being worked on, or anywhere more appropriate for such state
