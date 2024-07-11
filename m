From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Thu, 11 Jul 2024 19:17:50 +0000
Message-ID: <326345.c2223706788@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2223706788
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if it's just the `.signature.p7` file you need to strip out for it to be deterministic?  I had to strip those out when patching packages because it's not valid when the package is repacked, so it would be nice if they were already gone in the fixed-output derivation.

Do you have any real examples of the same package existing on multiple sources?  In my experience it happens most on the packages with lots of sources in nuget.config.  `roslyn` might be a good one to try.  You could modify nuget-to-nix to always check all the sources for a package (instead of stopping on the first that has it), and compare them all.
