From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Sun, 16 Feb 2025 08:16:09 +0000
Message-ID: <381668.c2661312966@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#issuecomment-2661312966
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW regarding the CI errors, another option is to put in `all-packages.nix` the lines:
> 
> ```nix
> tectonic-unwrapped = tectonic.unwrapped;
> biber-for-tectonic = tectonic.biber;
> ```

I have pushed this implementation (indeed, the `pkgs/by-name` stubs are problematic as it breaks `.override`; that would be very confusing for users).

Another option is that we actually split it into three packages; this is probably the cleanest way to do it, but then we need to maintain 3 packages living in 3 different subdirectories... This alternative is implemented in https://github.com/NixOS/nixpkgs/compare/2bd107341390c2086cf1c93705abb78c7ee52593

I am fine with either solution. Which do you prefer? :laughing:
