From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 09:10:40 +0000
Message-ID: <268378.rc1398360607@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398360607
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comfyui/default.nix b/pkgs/applications/misc/comfyui/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "comfyanonymous";
> +    repo = "ComfyUI";
> +    rev = version;
> +    hash = "sha256-UuBOPMkbUpfPoQr70OcmakuaGisKiSrXwv4kTuCdzV4=";
> +  };
> +
> +  propagatedBuildInputs = [

Are you sure this works? I don't think the standard `mkDerivation`  is going to use these.
You should create a python interpreter using `python3.withPackages` and use that on line 37.
