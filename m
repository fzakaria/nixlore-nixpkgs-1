From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Tue, 19 Dec 2023 00:23:31 +0000
Message-ID: <262152.rc1430777013@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1430777013
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,584 @@
> [...]
> +    maintainers = lib.teams.bazel.members;
> +    inherit platforms;
> +  };
> +
> +  # Bazel starts a local server and needs to bind a local address.
> +  __darwinAllowLocalNetworking = true;
> +
> +  buildInputs = [ buildJdk bashWithDefaultShellUtils ] ++ defaultShellUtils;

`buildJdk` might need to be in `nativeBuildInputs`, but it would only make a difference if you have different `buildJdk` and `runJdk`.
