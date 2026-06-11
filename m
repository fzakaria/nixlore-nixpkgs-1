From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Thu, 11 Jun 2026 18:00:21 +0000
Message-ID: <521762.rc3398053473@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc3397732459@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc3397732459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3398053473
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260611180021.SH2mgnNPftXWVxkiKuiHbYbhPsI60kSaq7DopVpv8XE@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,285 @@
> [...]
> +        writableTmpDirAsHomeHook
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [
> +        autoPatchelfHook
> +      ];
> +
> +      buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
> +        map lib.getLib [

I did only test it on Darwin! You might have to do more legwork on your end to get it working, because that was the last suggestion I had on my end, and obviously I don't want to just make it darwin-locked. 

Fairly sure the current buildinputs aren't needed at all in Darwin, however.
