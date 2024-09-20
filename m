From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: Missing amd and intel gpu encoding deps
Date: Fri, 20 Sep 2024 15:28:34 +0000
Message-ID: <343169.c2363991891@nixpkgs.nixlore.dev>
In-Reply-To: <343169@nixpkgs.nixlore.dev>
References: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169#issuecomment-2363991891
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The AMD VAAPI driver is just part of Mesa so should be present if you have working graphics already.
> 
> I think we just need to always enable the `autoAddDriverRunpath` hook since we need to use the system OpenGL drivers regardless if we are using CUDA or not.
> 
> If you use the CUDA version of the package, then does the video encoding (using AMD) work? Set:
> 
> ```nix
> services.sunshine.package = pkgs.sunshine.overrideAttrs(p: { 
>     nativeBuildInputs = p.nativeBuildInputs ++ [ pkgs.autoAddDriverRunpath ];
>   }
> );
> ```

I'll have to try this again with my friend, since together our connection is slow enough to require encoding.
