From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: add support for installing pre-release tools
Date: Sat, 18 Jan 2025 08:31:48 +0000
Message-ID: <374663.c2599629814@nixpkgs.nixlore.dev>
In-Reply-To: <374663@nixpkgs.nixlore.dev>
References: <374663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374663#issuecomment-2599629814
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would specifying the version (--version ${version}) explicitly avoid the need for --prerelease?

~~No, specifying an alpha version explicitly isn't enough. The pre release flag needs to be there to install a non official version or you get an error.~~

I'll do some more checks. Just noticed the command errors out if we pass both version and pre release flags...

But I agree we should pass the pinned version to the DotNet tool installation command.

I'll also update the regex in the install script.
