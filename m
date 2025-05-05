From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 16:43:55 +0000
Message-ID: <397658.rc2073796349@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073796349
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,219 @@
> [...]
> +  patches = [
> +    (replaceVars ./0001-gui-override-Qt6-libexec-path.patch {
> +      qt6libexec = "${qt6.qtbase}/libexec/";
> +    })
> +    (replaceVars ./0002-sundials-override-shared-object-paths.patch {
> +      inherit (fmpy.passthru) cvode;
> +    })
> +    ./0003-remoting-client-create-lockfile-with-explicit-r-w.patch

> On the top of my mind, what remains is reporting the build error upstream (unfortunately PRs are not accepted for legal reasons; I have included a commented patch herein for the time being).

Could you expand on that a bit, in a comment above the patch?
