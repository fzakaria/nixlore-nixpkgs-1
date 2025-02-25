From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Tue, 25 Feb 2025 09:04:26 +0000
Message-ID: <347792.rc1969314423@nixpkgs.nixlore.dev>
In-Reply-To: <347792.patch.48f87ec946fe@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev> <347792.patch.48f87ec946fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#discussion_r1969314423
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    udev
> +  ];
> +
> +  # Allow for sommelier to be disabled as it can cause problems.
> +  wrapArgs = [
> +    "--prefix PATH : ${
> +      lib.makeBinPath (
> +        lib.optional withSommelier [ sommelier ]

`lib.optional` already returns a list.
```suggestion
        lib.optionals withSommelier [ sommelier ]
```
