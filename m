From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 00:09:29 +0000
Message-ID: <393448.rc2015158932@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015158932
X-GitHub-Login: johnrichardrinehart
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

> I'm still not sure if i'm understanding correctly, the fetched code won't ever change unless the hash argument is updated. So upstream cannot magically force push a tag and screw with our code. Pinning by commit hash instead of a tag is not common in nixpkgs afaik.

Different people fetching at points in time across a force-pushed tag would fetch the "wrong" revision if the source is stored in something like `cache.nixos.org` and the user has that substituter configured (default) since the source will be resolved by the pinned `hash` argument in the FOD, not the hash of the source code as would be determined by the resolved revision at that point in time. Users who want to guarantee they have the right source when using a tag reference would need to "empty out" the `hash` argument in order to force it to re-validate (annoying and error prone). Tags are impure and more annoying to deal with, generally, IME.
