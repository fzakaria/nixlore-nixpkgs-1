From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] extract_otp_secrets: init at 2.11.0 + dependencies
Date: Wed, 09 Jul 2025 19:17:14 +0000
Message-ID: <423777.rc2195802192@nixpkgs.nixlore.dev>
In-Reply-To: <423777.rc2195538933@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev> <423777.rc2195538933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777#discussion_r2195802192
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract_otp_secrets/dependencies.diff b/pkgs/by-name/ex/extract_otp_secrets/dependencies.diff
> @@ -0,0 +1,12 @@
> [...]
> +index 7364948..d67c580 100644
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -1,7 +1,5 @@
> + [build-system]
> + requires = [
> +-  "pip",
> +-  "nuitka",

To avoid unused dependencies. The resulting package isn't affected at all since neither pip nor nuitka are actually used during the build. Should I remove the patch?
