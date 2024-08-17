From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indi-full: Indi 3rdparty refactor
Date: Sat, 17 Aug 2024 19:53:25 +0000
Message-ID: <306650.rc1720825217@nixpkgs.nixlore.dev>
In-Reply-To: <306650.patch.d2367c3f7e85@nixpkgs.nixlore.dev>
References: <306650@nixpkgs.nixlore.dev> <306650.patch.d2367c3f7e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306650#discussion_r1720825217
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/indi-with-drivers/package.nix b/pkgs/by-name/in/indi-with-drivers/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  paths = [ indilib ] ++ extraDrivers;
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postBuild =
> +    if extraDrivers == [ ] then

It makes sense to invert the condition and use `lib.optionalString` here.
