From: "rrrodzilla" <rrrodzilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Fri, 06 Sep 2024 17:09:10 +0000
Message-ID: <340011.rc1747459540@nixpkgs.nixlore.dev>
In-Reply-To: <340011.rc1746989367@nixpkgs.nixlore.dev>
References: <340011@nixpkgs.nixlore.dev> <340011.rc1746989367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340011#discussion_r1747459540
X-GitHub-Login: rrrodzilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # Specify which Python imports to check to verify the installation
> +  pythonImportsCheck = [ "autogluon" ];
> +
> +  # Package metadata
> +  meta = with lib; {
> +    description = "AutoGluon: AutoML Toolkit for Deep Learning";
> +    homepage = "https://github.com/autogluon/autogluon";
> +

@yunfachi Thanks for the suggestion! Since AutoGluon is a Python library without a primary executable in $out/bin/, it doesn't seem appropriate to set meta.mainProgram in this case, as per the guidelines. Let me know if you think otherwise!
