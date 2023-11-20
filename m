From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto{11,17,19}: init at 11.0.20.9.1/17.0.8.8.1/19.0.2.7.1
Date: Mon, 20 Nov 2023 15:10:45 +0000
Message-ID: <263736.rc1399343867@nixpkgs.nixlore.dev>
In-Reply-To: <263736.rc1382517376@nixpkgs.nixlore.dev>
References: <263736@nixpkgs.nixlore.dev> <263736.rc1382517376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263736#discussion_r1399343867
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
> @@ -0,0 +1,39 @@
> [...]
> +    correttoVersion = "11.0.20.9.1";
> +    src = fetchFromGitHub {
> +      owner = "corretto";
> +      repo = "corretto-11";
> +      rev = "b880bdc8397ec3dd6b7cd4b837ce846c9e902783";
> +      sha256 = "sha256-IomJHQn0ZgqsBZ5BrRqVrEOhTq7wjLiIKMQlz53JxsU=";
> +    };
> +    self = corretto11;

self is used in python to do the same thing, but what you're doing here is much simpler so you can just use `finalAttrs.finalPackage`

https://ryantm.github.io/nixpkgs/using/overrides/#sec-pkg-overrideAttrs
