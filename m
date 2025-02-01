From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Sat, 01 Feb 2025 17:56:54 +0000
Message-ID: <378580.rc1938316525@nixpkgs.nixlore.dev>
In-Reply-To: <378580.patch.a6dbc4b689a0@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev> <378580.patch.a6dbc4b689a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#discussion_r1938316525
X-GitHub-Login: Mic92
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

Not sure what splicing is in this file, but intuitivly I would say this should be:
```suggestion
    ${buildPackages.coreutils}/bin/cat > ./run-vm <<EOF
```
