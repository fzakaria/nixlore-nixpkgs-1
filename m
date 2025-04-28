From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Mon, 28 Apr 2025 13:08:10 +0000
Message-ID: <400088.rc2063620540@nixpkgs.nixlore.dev>
In-Reply-To: <400088.patch.3cdb4eceaaa8@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.patch.3cdb4eceaaa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2063620540
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix b/pkgs/by-name/cu/cusf-predictor-wrapper/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "CUSF standalone predictor";
> +    homepage = "https://github.com/darksidelemm/cusf_predictor_wrapper";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
deprecated

Also, [some files](https://github.com/darksidelemm/cusf_predictor_wrapper/blob/f4352834a037e3e2bf01a3fd7d5a25aa482e27c6/src/util/getline.c#L4-L7) are licensed under the gpl2Plus and [others](https://github.com/darksidelemm/cusf_predictor_wrapper/tree/f4352834a037e3e2bf01a3fd7d5a25aa482e27c6/src/ini) are licensed under the mit.
