From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-365: init at 12.8.2.17001
Date: Thu, 25 Jul 2024 07:58:05 +0000
Message-ID: <329296.rc1691011535@nixpkgs.nixlore.dev>
In-Reply-To: <329296.rc1690773948@nixpkgs.nixlore.dev>
References: <329296@nixpkgs.nixlore.dev> <329296.rc1690773948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329296#discussion_r1691011535
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-365/package.nix b/pkgs/by-name/wp/wpsoffice-365/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    homepage = "https://365.wps.cn";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    hydraPlatforms = [ ];
> +    license = licenses.unfreeRedistributable;

> make sure wpsoffice-365 is redistributable, otherwise use `licenses.unfree`

For personal users, the end-user license in `wpsoffice-365` is the same as `wpsoffice`. If `wpsoffice` permits us to do so, so be `wpsoffice-365`.
For institute users (gov, enterprise, etc.). Their license seems also not restrict distribution. See https://privacy.wps.cn/policies/eula/wps-office-institution for more info.

For me, it should be fine to keep `licenses.unfreeRedistributable`.
