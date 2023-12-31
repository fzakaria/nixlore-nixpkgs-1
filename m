From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 31 Dec 2023 06:59:59 +0000
Message-ID: <277814.rc1438836077@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1438769645@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1438769645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1438836077
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "FRequest";
> +    rev = "v${version}";
> +    hash = "sha256-fdn3MK5GWBOhJjpMtRaytO9EsVzz6KJknDhqWtAyXCc=";
> +  };
> +
> +  commonLibsSrc = fetchFromGitHub {
> +    owner = "fabiobento512";
> +    name = "CommonLibs";

@SuperSandro2000 , I don't think this is possible with the current setup.

Basically the upstream compilation process requires the following directory structure:

```
FREquest
  // contents of the FRequest repository
CommonLibs
  // contents of the common lib repository
CommonUtils
  // contents of the common utils repository
```

I believe `FRequest` literally references `../CommonLibs`.

It seems that adding `name` to the sources tells the unpacker to give me this exact directory structure that is needed. Setting `sourceRoot` (apart from not failing due to multiple sources) changes directory exactly to the `FRequest` where I need to build the `.pro` file.
