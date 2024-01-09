From: "vncsb" <vncsb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: init at 1.1.0
Date: Tue, 09 Jan 2024 23:08:39 +0000
Message-ID: <275531.rc1446712169@nixpkgs.nixlore.dev>
In-Reply-To: <275531.rc1446408374@nixpkgs.nixlore.dev>
References: <275531@nixpkgs.nixlore.dev> <275531.rc1446408374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275531#discussion_r1446712169
X-GitHub-Login: vncsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/netexec/default.nix b/pkgs/tools/security/netexec/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +      hash = "sha256-mDVKvY7+c9WhDyEJnYC774Xs7ffKIqQW/yAlClGs2RY=";
> +    };
> +    propagatedBuildInputs = with python.pkgs; [
> +      python-easyconfig
> +      jsonform
> +      jsonsir
> +    ];
> +  };

I made the decision to not split every dependency in its own package definition based on state and popularity of these dependencies: `resource`, `jsonsir`, `jsonform` and `python-easyconfig` are all made by the same person, together they must add up to only 20 stars and don't get updated in 7~10 years.
So after reading [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) I was thinking that it would not be desirable to add theses pkgs seeing that they don't seem relevant to other packages or users.

I 100% agree that `dploot` should have its own package definition but am confused about the others.
