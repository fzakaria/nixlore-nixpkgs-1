From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fertilizer: init at 0.3.0
Date: Sun, 12 Jan 2025 01:43:31 +0000
Message-ID: <366988.rc1912345377@nixpkgs.nixlore.dev>
In-Reply-To: <366988.rc1911871449@nixpkgs.nixlore.dev>
References: <366988@nixpkgs.nixlore.dev> <366988.rc1911871449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366988#discussion_r1912345377
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    requests-mock
> +  ];
> +
> +  pythonImportsCheck = [ "fertilizer" ];
> +
> +  meta = {
> +    description = "Cross-seeding tool for music";
> +    homepage = "https://github.com/moleculekayak/fertilizer";

I see, I didn't know the problem the override causes. Maybe `let tag = ... in ~` and `inherit tag;` syntax helps this.
The `changelog` field itself is useful, so could you add it to the derivation?
