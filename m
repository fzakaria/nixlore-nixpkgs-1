From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corretto{11,17,19}: init at 11.0.20.9.1/17.0.8.8.1/19.0.2.7.1
Date: Sun, 05 Nov 2023 06:53:13 +0000
Message-ID: <263736.rc1382517686@nixpkgs.nixlore.dev>
In-Reply-To: <263736.patch.3cd0e6f2d380@nixpkgs.nixlore.dev>
References: <263736@nixpkgs.nixlore.dev> <263736.patch.3cd0e6f2d380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263736#discussion_r1382517686
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
> @@ -0,0 +1,39 @@
> [...]
> +      repo = "corretto-11";
> +      rev = "b880bdc8397ec3dd6b7cd4b837ce846c9e902783";
> +      sha256 = "sha256-IomJHQn0ZgqsBZ5BrRqVrEOhTq7wjLiIKMQlz53JxsU=";
> +    };
> +    self = corretto11;
> +  };
> +in
> +corretto.overrideAttrs (oldAttrs: {

Initially, I had experimented with further arguments for `mk-corretto` but it felt cumbersome. Also, corretto11 will be removed before the newer versions so I think it is better to make `mk-corretto` compatible with (more or less) current versions of the Corretto srcs.
