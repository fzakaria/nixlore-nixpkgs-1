From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: add giflib build dependency
Date: Sun, 17 Mar 2024 21:40:37 +0000
Message-ID: <296681.c2002626393@nixpkgs.nixlore.dev>
In-Reply-To: <296681@nixpkgs.nixlore.dev>
References: <296681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296681#issuecomment-2002626393
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I wouldn't expect sandboxing to help here since the helper JS is explicitly looking at system paths... unfortunate way of doing what they are doing. 

I don't really like the idea of adding more optional dependencies each time their JS code finds a new system install on someone's computer, especially since depending on how the results of that JS helper are used, we may add the dependency to the Nix derivation only to have it not used unless you happen to have the same library on your machine outside of Nix.

I wonder if it's worth patching the JS in the canvas project somehow to avoid this mess.
