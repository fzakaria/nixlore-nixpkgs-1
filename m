From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Common pattern of `.${stdenv.hostPlatform.system} or (throw "Unsupported platform: ${stdenv.hostPlatform.system}")` should be encapsulated in library function
Date: Fri, 24 May 2024 20:53:57 +0000
Message-ID: <314224.c2130341698@nixpkgs.nixlore.dev>
In-Reply-To: <314224@nixpkgs.nixlore.dev>
References: <314224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314224#issuecomment-2130341698
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Perhaps this could be something that is handled by `mkDerivation`?
> 
> You are right, maybe we should have a unified pattern like `srcForSystem`.

This is not as important for `src`, but for `version` it definitely is needed if versions differ by platform. See #313741. Hence `srcForSystem` is too specific to `src`.
