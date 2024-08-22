From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Thu, 22 Aug 2024 09:57:52 +0000
Message-ID: <334700.rc1726747017@nixpkgs.nixlore.dev>
In-Reply-To: <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1726747017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    installPhase = ''cp ./reSnap.sh $out'';
> +    phases = [
> +      "unpackPhase"
> +      "patchPhase"
> +      "installPhase"
> +    ];
> +    postPatch = ''
> +      substituteInPlace ./reSnap.sh --replace-quiet "\$0" "reSnap"

```suggestion
      substituteInPlace ./reSnap.sh --replace-fail "\$0" "reSnap"
```
