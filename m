From: "armadilloT" <armadilloT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Tue, 29 Apr 2025 06:55:44 +0000
Message-ID: <402555.rc2065645604@nixpkgs.nixlore.dev>
In-Reply-To: <402555.rc2065111366@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.rc2065111366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2065645604
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    rsync
> +    perl
> +    wget
> +    llvmPackages.openmp
> +    zlib

I've changed some stuff in the file that I haven't committed just yet, but I will admit I am confused on the necessity of patchSheBangs. Altering installFlags to include bin allows the scripts to be wrapped into that file. 

I've had patchSheBangs be recommended twice now (the first time you would have seen in the original PR #400460), and in truth I do not totally understand it's purpose.

Also I have moved the deps into buildInputs. Commit will arrive shortly.
