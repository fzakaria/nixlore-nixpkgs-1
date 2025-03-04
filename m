From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Tue, 04 Mar 2025 15:19:42 +0000
Message-ID: <385259.c2697998505@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2697998505
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't thinking of anything as complicated that.  There are lots of ways you could obfuscate dependencies from nix, in any language.  It just happens that C# has a particularly easy one because string literals end up as UTF-16, and nix doesn't support that.

Well, we detect `DllImport` on `patchcil`, however random loose strings containing libraries could mean anything, from a command being sent over ssh to a remote machine, a partial path to upload or download a file from a server, interact with things inside a docker container and so on and so forth. The issue is that just replacing strings at random is not enough, we need to know what the string is being used for to ensure we're only replacing strings that actually are used to execute a program or load as a library.

> At least it seems like `DllImport` isn't a problem, though I'm not sure what sort of guarantees we have about it staying that way.

Well, if it does become a problem, we can use `patchcil` for that whenever I get around to fixing its PR 😅
