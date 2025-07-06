From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Sun, 06 Jul 2025 17:19:59 +0000
Message-ID: <420437.rc2188479789@nixpkgs.nixlore.dev>
In-Reply-To: <420437.rc2177756071@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.rc2177756071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2188479789
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wacz/default.nix b/pkgs/development/python-modules/wacz/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    # signing = [
> +    #   authsign # not packaged
> +    # ];
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    jsonlines # Not even actually used...

I opened https://github.com/webrecorder/py-wacz/pull/47 to clean this up. `jsonlines` is used transitively through `frictionless` if it's in the PYTHONPATH and `wacz` should depend simply on `frictionless[json]`.
