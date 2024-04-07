From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 07 Apr 2024 14:39:30 +0000
Message-ID: <296461.rc1554988720@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1549126877@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1549126877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1554988720
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    rev = "${pname}-${version}";
> +    hash = "sha256-HfmvLi9IBWlaGAn2Ej4Bnm4b3l19jEXwNl5IUkdVxi0=";
> +  };
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +  propagatedBuildInputs = [

I don't agree with putting things in `outputs.dev`

So I just did the way I should have done it in the first place: I replaced `propagatedBuildInputs` with `buildInputs`.
For `libmambapy` , I added the needed packages in `buildInputs` and noticed that there were a couple that I could remove.

They are ultimately different packages, so they could eventually evolve differently and I think this is the best approach long term.
