From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Tue, 31 Oct 2023 05:51:45 +0000
Message-ID: <262152.rc1377084327@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.87716d062255@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.87716d062255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1377084327
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/tests.nix
> @@ -0,0 +1,167 @@
> [...]
> +  vanilla = callBazelTests { };
> +  withNixHacks = callBazelTests { bazel = bazelWithNixHacks; };
> +
> +  # downstream packages using buildBazelPackage
> +  # fixed-output hashes of the fetch phase need to be spot-checked manually
> +  downstream = recurseIntoAttrs ({
> +    inherit bazel-watcher;
> +  });

Does this even do anything? It uses `bazel_5` explicitly, so it would only make sense in the `bazel_5` derivation.
