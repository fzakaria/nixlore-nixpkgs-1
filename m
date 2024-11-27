From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Wed, 27 Nov 2024 23:24:21 +0000
Message-ID: <359152.rc1861339810@nixpkgs.nixlore.dev>
In-Reply-To: <359152.rc1861320879@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.rc1861320879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861339810
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdeb/default.nix b/pkgs/build-support/fetchdeb/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  );
> +in
> +fetchurl (
> +  args
> +  // {
> +    inherit name;
> +    nativeBuildInputs = [ dpkg ];
> +    downloadToTemp = true;

Yeah, I really hate options which are passed in and have no effect. So I like something like:
```suggestion
    downloadToTemp = assert lib.assertMsg (args.downloadToTemp or true) "downloadToTemp must be set to `true` for `fetchdeb` to work"; true;
```
