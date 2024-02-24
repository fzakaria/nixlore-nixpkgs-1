From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-instafix: init at 0.2.1
Date: Sat, 24 Feb 2024 18:10:43 +0000
Message-ID: <275402.rc1501676035@nixpkgs.nixlore.dev>
In-Reply-To: <275402.patch.6cabf8e212d0@nixpkgs.nixlore.dev>
References: <275402@nixpkgs.nixlore.dev> <275402.patch.6cabf8e212d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275402#discussion_r1501676035
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-instafix/package.nix b/pkgs/by-name/gi/git-instafix/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeCheckInputs = [ git ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/git-instafix --prefix PATH : ${lib.makeBinPath [ git ]}
> +  '';

Ideally we should ask the author to make the git binary configurable. But for the first version this should be fine.
