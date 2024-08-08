From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped, tectonic: fix build
Date: Thu, 08 Aug 2024 12:36:34 +0000
Message-ID: <333143.rc1709399194@nixpkgs.nixlore.dev>
In-Reply-To: <333143.rc1709009308@nixpkgs.nixlore.dev>
References: <333143@nixpkgs.nixlore.dev> <333143.rc1709009308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333143#discussion_r1709399194
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
> @@ -16,20 +16,37 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "tectonic-typesetting";
> +      repo = "tectonic";
> +      rev = "tectonic@${version}";
> +      sha256 = "sha256-xZHYiaQ8ASUwu0ieHIXcjRaH06SQoB6OR1y7Ok+FjAs=";
> +    };
> +    patches = [
> +      /** patch Cargo.lock to fix build with rust 1.80 */

> describe the obvious

From the url it is not obvious that we are patching the Cargo.lock file, but whatever, I don't mind this, committing...
