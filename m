From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 04 Jul 2025 07:01:20 +0000
Message-ID: <420437.rc2184575298@nixpkgs.nixlore.dev>
In-Reply-To: <420437.rc2177756071@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.rc2177756071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2184575298
X-GitHub-Login: doronbehar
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

> Right, the `import jsonlines` is the only place where it's used, and from the git history it appears it's _never_ been actually used.

Then we should report upstream it is not required - I'm sure they'll appreciate our feedback. In general we don't want to add dependency links between packages unless it is absolutely needed.
