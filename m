From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 09:21:07 +0000
Message-ID: <393448.rc2016040973@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2016040973
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule {
> +  pname = "opkssh";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "openpubkey";
> +    repo = "opkssh";
> +    rev = version;

> Pretty normal for some projects to force-push tags

Force-pushing tags is generally regarded as bad practice and shouldn’t be considered “normal”, ever.

Using `tag = <tag>` may have certain drawbacks, but it has the important advantage of making it evident when a tag has been force-pushed, which should be treated as a red flag. In recent years, the Nix community has often responded to such incidents by opening an issue on the upstream repository to ask why the tag was changed.

So, could you please use `tag` here? If you feel strongly against it, feel free to open an issue on the `nixpkgs` project so we can properly address your concern.
