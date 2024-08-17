From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 01:19:59 +0000
Message-ID: <335277.rc1720508841@nixpkgs.nixlore.dev>
In-Reply-To: <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1720508841
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  postInstall = ''
> +    mkdir -p $xxd/bin
> +    ln -s $out/bin/tinyxxd $xxd/bin/xxd
> +  '';

I really do think that the additional output here adds no value; the only reason to separate out aliases like this is if you’re worried about polluting a shared global namespace, which isn’t a concern for Nix. I’d prefer to match what the upstream‐maintainer‐maintained Arch package does here and just `ln -s` directly into `$out`. (Who is going to think “I really want `tinyxxd` but not, like, as `xxd`”? I struggle to imagine the guy. Having `pkgs.tinyxxd` as distinct from `pkgs.xxd` but actually they’re the same – it just complicates the story, in my opinion. The core function of this piece of software is to provide an `xxd` you can use.)

If you have an intense strength of feeling about this, though, then I’ll leave it at this grumble.
