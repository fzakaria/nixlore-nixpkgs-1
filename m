From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrfutil: reinit at 7.11.1
Date: Tue, 17 Sep 2024 23:07:25 +0000
Message-ID: <327945.rc1764150497@nixpkgs.nixlore.dev>
In-Reply-To: <327945.rc1764107073@nixpkgs.nixlore.dev>
References: <327945@nixpkgs.nixlore.dev> <327945.rc1764107073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327945#discussion_r1764150497
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    mv data/* $out/
> +
> +    wrapProgram $out/bin/nrfutil \

I'm not sure it would work too well. `nrfutil` has a plugin-like system that will download external commands that also would need to be patched. The `nrfutil` launcher program doesn't really need `libusb` nor `jlink` itself, it's commands like `nrfutil-device` and possibly others that need them. The external commands get updates asynchronously and are downloaded using an undocumented index that could change at any time, so I think it makes more sense to just manage them through the `nrfutil` tool for now.
