From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Tue, 09 Apr 2024 17:48:48 +0000
Message-ID: <296199.rc1558080348@nixpkgs.nixlore.dev>
In-Reply-To: <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.patch.ba10aacec83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1558080348
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +  ];
> +  configureFlags = [
> +    "--prefix=${placeholder "out"}"
> +    "--sysconfdir=${placeholder "out"}/etc"

Is this really right? I read your comment, but when i run `nbfc_service`, it says

```
nbfc_service: ERROR: /nix/store/rwbgycfp46n8fhywg3rynhb1fl6v2kh5-nbfc-linux-0.1.15/etc/nbfc/nbfc.json: No such file or directory
```

also `/nix/store/rwbgycfp46n8fhywg3rynhb1fl6v2kh5-nbfc-linux-0.1.15/etc/nbfc` is empty and I'd argue that it should read the config file in `/etc/nbfc` and not in the package.
