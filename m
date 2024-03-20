From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codefresh: init at 0.87.3
Date: Wed, 20 Mar 2024 12:13:24 +0000
Message-ID: <290861.rc1531977788@nixpkgs.nixlore.dev>
In-Reply-To: <290861.patch.bacabfe50465@nixpkgs.nixlore.dev>
References: <290861@nixpkgs.nixlore.dev> <290861.patch.bacabfe50465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290861#discussion_r1531977788
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codefresh/package.nix b/pkgs/by-name/co/codefresh/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = codefresh;
> +    # codefresh needs to read a config file, this is faked out with a subshell
> +    command = "codefresh --cfconfig <(echo 'contexts:') version";
> +  };
> +
> +  meta = with lib; {

Tips:

1. remove `with lib;`
2. Keep meta attributes sorted alphabetically
