From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Tue, 04 Mar 2025 15:00:24 +0000
Message-ID: <385259.c2697940611@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2697940611
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, there's no sane way to detect libraries and/or libraries embedded in strings since it'd require advanced flow analysis as well as other types of things which would be extremely slow and complicated.

I wasn't thinking of anything as complicated that.  There are lots of ways you could obfuscate dependencies from nix, in any language.  It just happens that C# has a particularly easy one because string literals end up as UTF-16, and nix doesn't support that.

At least it seems like `DllImport` isn't a problem, though I'm not sure what sort of guarantees we have about it staying that way.
