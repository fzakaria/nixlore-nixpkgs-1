From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Tue, 17 Sep 2024 13:41:54 +0000
Message-ID: <337451.rc1763274563@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1743702845@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1743702845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1763274563
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/instant-scala/default.nix b/pkgs/development/tools/misc/instant-scala/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jatcwang";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "jqSvKTL8NzqjwqDj/+55YWecx2bnzuArP8RdfH5q/1U=";
> +  };
> +  
> +  propagateBuildInputs = [

Well, first of all, it should be `propagatedBuildInputs`, so I don't believe this is doing anything but defining a list that is not used?

propagatedBuildInputs is only for buildInputs that have to be "on the PATH" during a build of something that depends on your derivation. Instead you should patch the script, with patchShebangs and/or manually so that that is not necessary.
