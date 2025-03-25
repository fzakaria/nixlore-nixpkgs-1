From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix khelpcenter manpages
Date: Tue, 25 Mar 2025 03:13:40 +0000
Message-ID: <389602.rc2011221648@nixpkgs.nixlore.dev>
In-Reply-To: <389602.rc2008673630@nixpkgs.nixlore.dev>
References: <389602@nixpkgs.nixlore.dev> <389602.rc2008673630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389602#discussion_r2011221648
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/khelpcenter/default.nix b/pkgs/kde/gear/khelpcenter/default.nix
> @@ -1,14 +1,29 @@
> [...]
>  }:
>  mkKdeDerivation {
>    pname = "khelpcenter";
>  
>    extraBuildInputs = [
>      qtwebengine
>      xapian
> +    python3

Yes, `patchShebangs` runs automatically only requiring the interpreter to be added to `buildInputs`, unless the script is executed in build time.
