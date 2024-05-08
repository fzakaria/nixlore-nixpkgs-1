From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.shimmy: init at 1.3.0, python311Packages.dm-control: init at 1.0.19, python311Packages.noxe-xunitmp: init at 0.4.1
Date: Wed, 08 May 2024 11:49:36 +0000
Message-ID: <309980.rc1593900956@nixpkgs.nixlore.dev>
In-Reply-To: <309980.rc1593245144@nixpkgs.nixlore.dev>
References: <309980@nixpkgs.nixlore.dev> <309980.rc1593245144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309980#discussion_r1593900956
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "google-deepmind";
> +    repo = "dm_control";
> +    rev = "refs/tags/${version}";

> I think @GaetanLepage raises a valid concern, and actually, I agree with that committer. In that case, you can ignore this change. Also, could you please link to that committer's comment about this?

If I remember well, this was @SuperSandro2000, but I wouldn't be able to find the comment as it was ~1.5 years ago.

> On another note, maybe there should be a PR that clarifies this in the manual or somewhere else? I'm currently looking at the [manual](https://nixos.org/manual/nixpkgs/unstable/) and there are examples of `rev = version;` in many places. [Searching for `"rev = version;"` on nixpkgs reveals it's widely used as well](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22rev+%3D+version%3B%22+path%3A%2F%5Epkgs%5C%2F%2F&type=code)

I asked around and no-one seems to have a strong preference.
Relevant work: https://github.com/NixOS/nixpkgs/pull/153386
