From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:11:29 +0000
Message-ID: <336097.rc1725364633@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725364633
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/utils.nix b/pkgs/applications/editors/lapce/utils.nix
> @@ -0,0 +1,80 @@
> [...]
> +      in
> +      {
> +        name = file;
> +        nativeBuildInputs = [
> +          curl
> +          cacert
> +        ];
> +        phases = [ "installPhase" ];

isn't `phase` depreciated in favor of `dont[...] = true;`?
- https://github.com/NixOS/nixpkgs/issues/28910

```suggestion
      dontUnpack = true;
      dontBuild = true;
```

(same for the second one)
