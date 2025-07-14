From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-python: init at 0.1.12
Date: Mon, 14 Jul 2025 20:46:57 +0000
Message-ID: <288952.rc2205783512@nixpkgs.nixlore.dev>
In-Reply-To: <288952.patch.09fa1c430715@nixpkgs.nixlore.dev>
References: <288952@nixpkgs.nixlore.dev> <288952.patch.09fa1c430715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288952#discussion_r2205783512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rclone-python/default.nix b/pkgs/development/python-modules/rclone-python/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "kqHSHF4iVXTbQ4kIpCUi7/l+Rn8L/uvSAHyDcjqDSos=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    rclone

Don't propagate non-Python dependencies!
Hardcode the path to rclone instead.
