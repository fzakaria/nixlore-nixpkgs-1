From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apriltag: init at v3.4.3
Date: Sun, 23 Mar 2025 11:43:42 +0000
Message-ID: <392308.rc2009089171@nixpkgs.nixlore.dev>
In-Reply-To: <392308.rc2009071891@nixpkgs.nixlore.dev>
References: <392308@nixpkgs.nixlore.dev> <392308.rc2009071891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392308#discussion_r2009089171
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apriltag/package.nix b/pkgs/by-name/ap/apriltag/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  propagatedBuildInputs = [ python3.pkgs.numpy ];
> +
> +  cmakeFlags = [ "-DBUILD_EXAMPLES=ON" ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

`maintainers = with lib.maintainers; [ phodina ]`. The issue is the general `with lib;` at the top of the `meta` attribute, not the `with` in the `maintainers` attribute.
