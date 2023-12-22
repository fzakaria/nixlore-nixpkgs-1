From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at 0.14.171
Date: Fri, 22 Dec 2023 12:21:06 +0000
Message-ID: <275556.rc1435011228@nixpkgs.nixlore.dev>
In-Reply-To: <275556.rc1434986451@nixpkgs.nixlore.dev>
References: <275556@nixpkgs.nixlore.dev> <275556.rc1434986451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275556#discussion_r1435011228
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = tigerbeetle;
> +      command = "tigerbeetle version";
> +    };
> +    updateScript = nix-update-script { };

Yep, they release a new version ~every week, which is why I set up an `updateScript` to automate at least a bit of the process. Once this PR gets merged I'll stay on top of the bot PRs to bump the version.
