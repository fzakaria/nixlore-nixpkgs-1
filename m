From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Wed, 17 Jul 2024 06:41:33 +0000
Message-ID: <327592.rc1680498890@nixpkgs.nixlore.dev>
In-Reply-To: <327592.rc1679423446@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev> <327592.rc1679423446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#discussion_r1680498890
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -20,27 +19,38 @@
> [...]
>  
> +  mitmCache = gradle.fetchDeps {
> +    inherit pname;
> +    data = ./deps.json;
> +  };
> +
> +  gradleFlags = [
> +    "build"

What does `doCheck = true` do under-the-hood? Since I'm explicitly excluding the test task, or am I understanding this incorrectly?
