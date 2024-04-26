From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Fri, 26 Apr 2024 08:45:28 +0000
Message-ID: <306125.rc1580692869@nixpkgs.nixlore.dev>
In-Reply-To: <306125.rc1575895575@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.rc1575895575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1580692869
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mv "$out/bin/cli" "$out/bin/githooks-cli"
> +    mv "$out/bin/runner" "$out/bin/githooks-runner"
> +    mv "$out/bin/dialog" "$out/bin/githooks-dialog"
> +
> +    wrapProgram "$out/bin/githooks-cli" --prefix PATH : ${lib.makeBinPath [git]}

Sorry, I mean the wrappers should be generated in `postFixup`, but the `mv` should be in `postInstall`. Also using `install` will be better than `mv`.
