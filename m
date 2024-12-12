From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 12 Dec 2024 21:34:29 +0000
Message-ID: <345554.rc1882917818@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1882917818
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    "-k 'not test_all_handlers[filesystem.extfs]'"
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = with python3.pkgs; [
> +    versionCheckHook
> +  ];

I'm not sure how this worked before
```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
```
