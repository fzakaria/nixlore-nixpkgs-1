From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Common pattern of `.${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}")` should be encapsulated in library function
Date: Sun, 26 May 2024 03:29:59 +0000
Message-ID: <314224.c2132048361@nixpkgs.nixlore.dev>
In-Reply-To: <314224@nixpkgs.nixlore.dev>
References: <314224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314224#issuecomment-2132048361
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also after considering this further, this seems like unnecessary boilerplate. If a platform isn't listed in `meta.platforms` then we shouldn't have to eval `src` or `version` in the first place.

I'd rather just remove the need for such a `throw` at all.
