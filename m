From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frequest: init at 1.2a
Date: Sun, 31 Dec 2023 06:53:20 +0000
Message-ID: <277814.rc1438835329@nixpkgs.nixlore.dev>
In-Reply-To: <277814.rc1438769537@nixpkgs.nixlore.dev>
References: <277814@nixpkgs.nixlore.dev> <277814.rc1438769537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277814#discussion_r1438835329
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frequest/package.nix b/pkgs/by-name/fr/frequest/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = version;
> +
> +  srcs = [
> +    src
> +    commonLibsSrc
> +    commonUtilsSrc
> +  ];
> +  sourceRoot = src.name;

@SuperSandro2000 , removing it fails because the unpacker doesn't know which one to choose:

```
unpacking source archive /nix/store/f21vwbwsnxdj71wpx475pzh1xgg4yv4a-FRequest
unpacking source archive /nix/store/7g01fhxrb2cn9vr8wmr09f7mjjsxiy5y-CommonLibs
unpacking source archive /nix/store/h47hr43mchwz7jx6579gyk27b9a605z1-CommonUtils
unpacker produced multiple directories
```

If I remove one of the names, same happens. If I remove all the names:

```
unpacking source archive /nix/store/2gc9m307sv0hmx40qxnrblzpr50kccqz-source
unpacking source archive /nix/store/vdy7vjh8z93vn8s4zqg4klm2dncb5s3w-source
Cannot copy /nix/store/vdy7vjh8z93vn8s4zqg4klm2dncb5s3w-source to source: destination already exists!
Did you specify two "srcs" with the same "name"?
```
