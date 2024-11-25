From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gose: init at 0.8.0
Date: Mon, 25 Nov 2024 20:02:58 +0000
Message-ID: <354159.rc1857277921@nixpkgs.nixlore.dev>
In-Reply-To: <354159.patch.6347c8ba51d0@nixpkgs.nixlore.dev>
References: <354159@nixpkgs.nixlore.dev> <354159.patch.6347c8ba51d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354159#discussion_r1857277921
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  doInstallCheck = true;
> +
> +  prePatch = ''
> +    cp -r ${frontend} frontend/dist
> +  '';
> +
> +  passthru = {
> +    updateScript = gitUpdater {

I am not sure gitUpdater will update rev and vendorHash. Did you check?
