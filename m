From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potential utility to install package icons
Date: Wed, 03 Jan 2024 10:11:34 +0000
Message-ID: <278256.c1875124396@nixpkgs.nixlore.dev>
In-Reply-To: <278256@nixpkgs.nixlore.dev>
References: <278256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278256#issuecomment-1875124396
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was thinking of the resizing issue since some apps give icons incompatible with hicolor theme sizes. Perhaps the utility could also abstract out resizing to save inconsistencies among all the packages (using different tools to resize such as `imagemagick`, etc.)

Perhaps a `makeIcon` function (similar to `makeDesktopItem`) which takes in a path and some meta data about it like the resolution and mime type. Then it can internally decide where to put it and if it needs resizing or not. This could also be achieved by a shell hook I mentioned originally.

Some general uses would be:
- PNG/SVG simply copied over to the right directory
- Resize before copying
- Adding multiple icons for different apps the same package would provide (like `LibreOffice`)
- ...more
