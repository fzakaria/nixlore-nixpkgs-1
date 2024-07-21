From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 14:24:36 +0000
Message-ID: <326272.rc1685750986@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685732416@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685732416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685750986
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      mkdir $out
> +      cp -r . $out
> +    '';
> +  };
> +
> +  # wraps `fopen()` for finding firmware files
> +  wrapperLibName = "wrapper-lib.so";
> +  wrapperLib = stdenv.mkDerivation {

It probably would; to be honest I didn't know about it before and didn't test it.

Still, this would affect the whole process, not only the calls in the library `libfprint-2-tod-1-broadcom.so` into which I inject the wrapper library, would it not? I guess in principle that is okay and should not be a problem in this case. But one could see it as a benefit that the wrapper library affects only those calls that are really necessary, and in particular only those from the corresponding library.

Personally I would probably still opt for this "less invasive" approach (if I understood `libdirect` right and my approach does in fact affect only necessary calls). But I am not too experienced in this respect, so if you think the added complexity of the wrapper-lib is a major drawback, I can try an alternative implementation via `libredirect`.
