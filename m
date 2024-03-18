From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 18 Mar 2024 13:16:17 +0000
Message-ID: <296679.rc1528511580@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1528511580
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "ownCloud Infinite Scale Stack ";
> +    homepage = "ownCloud Infinite Scale Stack ";
> +    changelog = "https://github.com/owncloud/ocis/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ payas ];
> +  };

Consider setting `sourceProvenance` to signify that this is using a prebuilt binary.

```suggestion
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
  };
```
