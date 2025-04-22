From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 06:07:01 +0000
Message-ID: <397878.rc2053390094@nixpkgs.nixlore.dev>
In-Reply-To: <397878.rc2053121382@nixpkgs.nixlore.dev>
References: <397878@nixpkgs.nixlore.dev> <397878.rc2053121382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397878#discussion_r2053390094
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  doCheck = true;
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  passthru.tests = {
> +    version = {

The proper hook is `versionCheckHook`, my bad. Check in `nixpkgs` to have some inspiration. This should not be in `passthru.tests`.
