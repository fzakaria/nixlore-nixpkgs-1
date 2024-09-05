From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 18:43:58 +0000
Message-ID: <331150.c2332410812@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332410812
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually hit the --no-build thing when attempting to package avalonia itself.  I ended up using stdenv instead of buildDotnetModule, so I didn't need to add an option.

https://github.com/NixOS/nixpkgs/pull/336824/files#r1729422852

I'm not sure if that was exactly the same problem.  I seem to recall they were explicitly calling `<MSBuild>`, and `--no-build` turns that into an error (which is not a great idea IMO).

In any case, I wouldn't object to a flag being added.  I could see this coming up again.
