From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Sun, 02 Feb 2025 12:15:53 +0000
Message-ID: <378580.rc1938477392@nixpkgs.nixlore.dev>
In-Reply-To: <378580.rc1938316525@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev> <378580.rc1938316525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#discussion_r1938477392
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -258,7 +257,7 @@ rec {
>      # Write the command to start the VM to a file so that the user can
>      # debug inside the VM if the build fails (when Nix is called with
>      # the -K option to preserve the temporary build directory).
> -    cat > ./run-vm <<EOF
> +    ${coreutils}/bin/cat > ./run-vm <<EOF

> But looks like this overall doesn't cross-compile well.

Yeah, I think so, too. For now, I will keep it as is (and was before).
