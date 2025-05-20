From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Tue, 20 May 2025 15:48:48 +0000
Message-ID: <407423.rc2098319259@nixpkgs.nixlore.dev>
In-Reply-To: <407423.rc2098281521@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.rc2098281521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2098319259
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pythonImportsCheck = [
> +    "omemo"
> +  ];
> +
> +  passthru.tests = {
> +    omemo.overridePythonAttrs = {
> +      doCheck = true;
> +    };

> Am I missing something, then?

Ah, you need to add it as an input for the passthru, I see.

This said, both ways apparently produce the same build result, so is there a difference?
