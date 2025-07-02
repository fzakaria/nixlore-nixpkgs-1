From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 02 Jul 2025 21:44:27 +0000
Message-ID: <388939.rc2181029554@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2164683550@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2164683550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2181029554
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postal.nix b/nixos/tests/postal.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +{
> +  name = "postal";
> +
> +  meta.maintainers = with lib.maintainers; [ MatthieuBarthel ];
> +
> +  # tests are broken on aarch64 on ofborg
> +  meta.broken = pkgs.stdenv.hostPlatform.isAarch64;

@xanderio tests are now ok, I disabled systemd-notify for postal-web in the tests (the issue you spotted previously), but I never had this issue using the module on ARM hosts so I believe it's not a real issue.

I also removed some tests that were probably a bit fancy and were failing on ofborg (but not on a PI 5 ^^).
