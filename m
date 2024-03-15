From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: init at init at 9-1
Date: Fri, 15 Mar 2024 06:27:30 +0000
Message-ID: <295785.rc1525810006@nixpkgs.nixlore.dev>
In-Reply-To: <295785.rc1524227440@nixpkgs.nixlore.dev>
References: <295785@nixpkgs.nixlore.dev> <295785.rc1524227440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1525810006
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildCommand = ''
> +    runHook preBuild
> +    mkdir -p $out/{bin,opt}
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf
> +    substituteInPlace $out/bin/compatibilitytool.vdf \
> +      --replace-fail '"install_path" "."' '"install_path" "${placeholder "out"}/opt"'

> > There is no case where a user would have to add proton-ge to an environment (e.g. `environment.systemPackages`), even less so an FHS environment.
> 
> Believe me, people will attempt precisely that and be confused why it doesn't work.

And it shouldn't work. proton-ge is a compatibility tool, not an executable.

Also, what about tools like steamtinkerlaunch that [also go in compatibilitytools.d](https://github.com/sonic2kk/steamtinkerlaunch/wiki/Steam-Compatibility-Tool)?
