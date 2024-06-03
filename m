From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyaudiosync: init at 1.1.1
Date: Mon, 03 Jun 2024 16:57:00 +0000
Message-ID: <316606.rc1624780278@nixpkgs.nixlore.dev>
In-Reply-To: <316606.patch.34f416de629c@nixpkgs.nixlore.dev>
References: <316606@nixpkgs.nixlore.dev> <316606.patch.34f416de629c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316606#discussion_r1624780278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyaudiosync/default.nix b/pkgs/applications/audio/easyaudiosync/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  patches =
> +    [
> +      ./0001-fix-project-name.patch
> +      ./0002-fix-qt67-deprecated-methods.patch
> +      ./0004-force-qt6.patch
> +    ]
> +    ++ lib.optionals isDarwin [

Can we apply this patch unconditional? Otherwise in an update we might not notice that the patch no longer applies
