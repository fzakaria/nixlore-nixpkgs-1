From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 12:23:39 +0000
Message-ID: <397658.rc2037222320@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2037222320
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +      cmakeFlags="-S native/remoting -B remoting/linux64 -D RPCLIB=${rpclib}"
> +      cmakeConfigurePhase
> +      cmake --build remoting/linux64 --config Release
> +    '';
> +
> +  # Some of tests are supposed to be failing in upstream, so we don't use
> +  # them for package verification at the moment.
> +  doCheck = false;

When this will be more mature, I'd make an effort to disable only the tests that fail, and put a comment to each upstream issue that describes a failure.
