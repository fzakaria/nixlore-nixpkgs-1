From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/c2fmzq-server: allow setting bool settings to false
Date: Mon, 08 Jan 2024 08:43:04 +0000
Message-ID: <279479.c1880579325@nixpkgs.nixlore.dev>
In-Reply-To: <279479@nixpkgs.nixlore.dev>
References: <279479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279479#issuecomment-1880579325
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we maybe use `apply` in the `settings` option to perform the bool to string conversion on that level?

@hmenke I don't quite understand it, can you explain it in more detail?

Adding an `apply` option to settings and only overriding the `mkBool` function to the `toGNUCommandLineShell` when `apply` is true seems unnecessary and unintuitive.
Or if you mean adding an `apply` option that is a function, so that the user can override `mkBool` (or even other parameters passed into `toGNUCommandLineShell`) seems unnecessary.
Both of my interpretations would expose a lower level working of the module to the user, which should be dealt with by us maintainers.
