From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hof: init at 0.6.9-beta.1
Date: Sat, 18 Nov 2023 11:21:40 +0000
Message-ID: <263683.rc1398191204@nixpkgs.nixlore.dev>
In-Reply-To: <263683.rc1398183686@nixpkgs.nixlore.dev>
References: <263683@nixpkgs.nixlore.dev> <263683.rc1398183686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263683#discussion_r1398191204
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner  = "hofstadter-io";
> +    repo   = "hof";
> +    rev    = "v${version}";
> +    hash   = "sha256-4yVP6DRHrsp52VxBhr7qppPhInYEsvPbIfxxQcRwHTw=";
> +  };

Just to try to bring to the debate.

Rec generates a bit of indirection on which variables is being used in different places, but it has the advantage of being more terse.
I think its a close call and really depends on what you prefer, terse vs obvious. (Obvious is also relative i think, its more obvious for new comers, but people used to it dont care that much anymore).

(The guy writing the guide you linked also thinks obvious beats terse)
