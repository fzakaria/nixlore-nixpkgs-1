From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Sat, 20 Sep 2025 10:22:17 +0000
Message-ID: <404946.c3314881240@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3314881240
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Option 3, "Extending the by-name interface" is already possible with what we have right now, see for example:

https://github.com/NixOS/nixpkgs/blob/41239f03433fe534c51a1526bed9214ab2a3582f/pkgs/by-name/ki/kikit/package.nix#L1

Aka, the overrides can be in `package.nix` and the package definition in `default.nix`.

These suffer from the problem of not propagating `.override`, though. Related PR: #441853
