From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-tree: init at 0.20.3
Date: Wed, 12 Jun 2024 08:17:38 +0000
Message-ID: <319146.rc1636026671@nixpkgs.nixlore.dev>
In-Reply-To: <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
References: <319146@nixpkgs.nixlore.dev> <319146.patch.4d8ba53242c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319146#discussion_r1636026671
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # I fixed them instead of skipping the offending tests
> +  # checkFlags = [ "-skip=TestTui" ];
> +  preCheck = ''
> +    substituteInPlace internal/tui/tui_test.go \
> +      --replace-fail /tmp/dep-tree-tests ${testFarm}
> +  '';
> +  meta = {
> +    description = "A tool for visualizing interconnectedness of codebases in multiple languages.";

`description` should not end with a period.
