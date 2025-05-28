From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: fix aider-chat's flake8 lint invocation for python
Date: Wed, 28 May 2025 19:36:45 +0000
Message-ID: <411827.rc2112618508@nixpkgs.nixlore.dev>
In-Reply-To: <411827.rc2112493817@nixpkgs.nixlore.dev>
References: <411827@nixpkgs.nixlore.dev> <411827.rc2112493817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411827#discussion_r2112618508
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/fix-flake8-invoke.patch b/pkgs/development/python-modules/aider-chat/fix-flake8-invoke.patch
> @@ -0,0 +1,13 @@
> [...]
> +@@ -136,9 +136,7 @@
> +     def flake8_lint(self, rel_fname):
> +         fatal = "E9,F821,F823,F831,F406,F407,F701,F702,F704,F706"
> +         flake8_cmd = [
> +-            sys.executable,
> +-            "-m",
> +-            "flake8",
> ++            "flake8",

I think so. This relies on the obscure fact that propagated inputs (which Python `dependencies` eventually won't be anymore) are added to the PATH.
