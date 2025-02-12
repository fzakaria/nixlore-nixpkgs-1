From: "charlieegan3" <charlieegan3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opa-envoy-plugin: init at 1.1.0-envoy-1
Date: Wed, 12 Feb 2025 09:09:58 +0000
Message-ID: <381198.rc1952252696@nixpkgs.nixlore.dev>
In-Reply-To: <381198.rc1951799381@nixpkgs.nixlore.dev>
References: <381198@nixpkgs.nixlore.dev> <381198.rc1951799381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381198#discussion_r1952252696
X-GitHub-Login: charlieegan3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  fetchFromGitHub,
> +  installShellFiles,
> +
> +  enableWasmEval ? false,
> +}:
> +
> +assert
> +  enableWasmEval && stdenv.hostPlatform.isDarwin

As this project is similar in many ways to OPA, this was copied from the open-policy-agent package, see here: https://github.com/NixOS/nixpkgs/blame/master/pkgs/by-name/op/open-policy-agent/package.nix#L11-L14. 

Let me know if there is a preferred way to do such things now and I can get it updated.
