From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Mon, 07 Apr 2025 16:41:37 +0000
Message-ID: <394335.rc2031625744@nixpkgs.nixlore.dev>
In-Reply-To: <394335.rc2026548298@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev> <394335.rc2026548298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#discussion_r2031625744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpsd/sconstrict-rundir-fixes.patch b/pkgs/by-name/gp/gpsd/sconstrict-rundir-fixes.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- gpsd-3.25.orig/SConscript	2025-03-29 13:33:34
> ++++ gpsd-3.25/SConscript	2025-03-29 13:34:24
> +@@ -398,11 +398,7 @@
> + else:
> +     def_group = "dialout"
> +
> +-# darwin and BSDs do not have /run, maybe others.
> +-if os.path.exists("/run"):

The diff I proposed should be deterministic and at the same time avoids conditional patches.
