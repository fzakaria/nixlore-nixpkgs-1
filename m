From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Thu, 04 Jul 2024 07:13:35 +0000
Message-ID: <324183.rc1665240796@nixpkgs.nixlore.dev>
In-Reply-To: <324183.rc1665234596@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.rc1665234596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1665240796
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      metadata for new files.
> +    '';
> +    homepage = "https://wiki.anidb.net/Avdump3";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode binaryBytecode ];
> +    # partial source code available under MIT license at https://github.com/DvdKhl/AVDump3
> +    license = with licenses; [ mit unfree ];
> +    maintainers = with maintainers; [ kini ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];

`x86_64-linux` is working. I don't have an `aarch64-linux` machine to test, but I see there are `.so` files for it in the archive. Any suggestion what to do here? Just mark it as `x86_64-linux` exclusive for now and wait for some ARM user to come along and offer to test it on their platform?
