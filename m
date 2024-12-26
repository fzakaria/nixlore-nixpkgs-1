From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: init at 0.19.0
Date: Thu, 26 Dec 2024 13:14:42 +0000
Message-ID: <349654.rc1897914295@nixpkgs.nixlore.dev>
In-Reply-To: <349654.rc1897458675@nixpkgs.nixlore.dev>
References: <349654@nixpkgs.nixlore.dev> <349654.rc1897458675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349654#discussion_r1897914295
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = copywrite;
> +    command = "copywrite --version";
> +    version = "${version}-${shortCommitHash}";
> +  };
> +

Thank you for the suggestion! To be honest, I would like to avoid adding more things to such simple derivation. I'd be happy to add `passthru.updateScript` if manual releases become too time-consuming to maintain. Otherwise , I feel it just doesn't add much. What you think?
