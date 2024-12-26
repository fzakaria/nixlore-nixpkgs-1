From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 26 Dec 2024 21:19:46 +0000
Message-ID: <366528.rc1898112339@nixpkgs.nixlore.dev>
In-Reply-To: <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.patch.cfd773a632d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1898112339
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,27 @@
>    extraCmakeFlags ? { },

It's true the semantics of `config.cudaSupport` is somewhat vague. I think my expectation would be something along the lines of `extraCmakeFlags ? optionalAttrs config.cudaSupport { GPU_API = "cuda"; }`, which would parallel how other packages accept `cudaSupport ? config.cudaSupport`
