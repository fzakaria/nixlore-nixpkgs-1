From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codefresh: init at 0.87.3
Date: Thu, 21 Mar 2024 16:21:13 +0000
Message-ID: <290861.rc1534237157@nixpkgs.nixlore.dev>
In-Reply-To: <290861.rc1531977788@nixpkgs.nixlore.dev>
References: <290861@nixpkgs.nixlore.dev> <290861.rc1531977788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290861#discussion_r1534237157
X-GitHub-Login: takac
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

Doesn't seem to have helped with the failing OfBorg test? Any ideas on how to fix that
