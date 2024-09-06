From: "mglazer" <mglazer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] go: Backport go 1.23 to nixos-24.05
Date: Fri, 06 Sep 2024 13:53:22 +0000
Message-ID: <339654.rc1747166188@nixpkgs.nixlore.dev>
In-Reply-To: <339654.patch.ae08f10b4fcb@nixpkgs.nixlore.dev>
References: <339654@nixpkgs.nixlore.dev> <339654.patch.ae08f10b4fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339654#discussion_r1747166188
X-GitHub-Login: mglazer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";
> +    description = "Go Programming language";
> +    homepage = "https://go.dev/";
> +    license = licenses.bsd3;
> +    maintainers = teams.golang.members;
> +    platforms = platforms.darwin ++ platforms.linux ++ platforms.wasi ++ platforms.freebsd;

The reason this is failing the cherrypick, is `platforms.wasi` was added here:

https://github.com/NixOS/nixpkgs/commit/050df1a7e6391db584d5bb88da6a845c26f19375

which is before go1.23 existed. I opted to _not_ add additional functionality that wasn't part of the strict set of cherrypicks when resolving the merge conflict. Happy to add platforms.wasi to go1.22 if that's desired.
