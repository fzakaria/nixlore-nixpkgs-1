From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Fri, 12 Jan 2024 17:28:30 +0000
Message-ID: <279285.c1889691095@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1889691095
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@huantianad Thanks for providing this change! I think it's a good idea to the built-in script to reduce the maintenance cost and make the Nix package more similar to other distros.

> Does this warrant a release note entry?

I definitely thing we need a release note since this is a breaking change. You should describe what users will need to do to from using the current package to the updated one.

> The application now searches for java in PATH instead of using jdk from the derivation.
>
> [...]
>
> Regarding the error, this is because the new wrapper now expects java to be in your PATH or JAVA_PATH. This does differ from the old behavior which pulls in jdk into the derivation. Do you think it would be good to replicate that old behavior?

This might be right for other distros but in my opinion it is really not the Nix way. A Nix package should declare all of its dependencies. The previous version relied on `jdk` so we should keep that behaviour. The caller can always override the package with `pkgs.jdt-language-server.override { jdk = myJdk; }`
