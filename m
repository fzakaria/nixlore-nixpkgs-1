From: "9glenda" <9glenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc0: init at 0.30.0
Date: Sun, 21 Apr 2024 13:27:52 +0000
Message-ID: <305525.rc1573752885@nixpkgs.nixlore.dev>
In-Reply-To: <305525.rc1573567180@nixpkgs.nixlore.dev>
References: <305525@nixpkgs.nixlore.dev> <305525.rc1573567180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305525#discussion_r1573752885
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lc0/package.nix b/pkgs/by-name/lc/lc0/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "-Daccelerate=false"
> +    "-Dmetal=disabled"
> +    "-Dembed=false"
> +  ] ++
> +  # in version 31 this option will be required
> +  (if version == "0.30.0" then [ ] else [ "-Dnative_cuda=false" ]);
> +
> +

I went with the `lib.versionAtLeast` approach. I prefer to not have to do extra work when updating. 

Should it be removed in future versions?
