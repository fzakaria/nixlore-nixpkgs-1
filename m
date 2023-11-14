From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 14 Nov 2023 15:37:45 +0000
Message-ID: <267461.rc1392800873@nixpkgs.nixlore.dev>
In-Reply-To: <267461.r1730032574@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.r1730032574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1392800873
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/changes.patch b/pkgs/shells/marcel/changes.patch
> @@ -0,0 +1,83 @@
> [...]
> +--- a/experiments/cp_behavior.py
> ++++ b/experiments/cp_behavior.py
> +@@ -31,7 +31,7 @@ def run(command, expected_err=None):
> +     else:
> +         process = subprocess.run(command,
> +                                  shell=True,
> +-                                 executable='/bin/bash',
> ++                                 executable='/run/current-system/sw/bin/bash',

this requires bash to be on path, this seems incorrect. if anything, `substituteInPlace` fits better than using a patch.
