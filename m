From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: fix build with goolm, enable checks & version test
Date: Fri, 08 Nov 2024 10:09:49 +0000
Message-ID: <353730.rc1834072648@nixpkgs.nixlore.dev>
In-Reply-To: <353730.rc1833394643@nixpkgs.nixlore.dev>
References: <353730@nixpkgs.nixlore.dev> <353730.rc1833394643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353730#discussion_r1834072648
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -32,16 +34,35 @@ buildGoModule rec {
> [...]
>    vendorHash = "sha256-bKQKO5RqgMrWq7NyNF1rj2CLp5SeBP80HWxF8MWnZ1U=";
>  
> -  doCheck = false;
> +  doCheck = true;
> +  preCheck =
> +    ''
> +      # Needed by the tests to be able to find libstdc++
> +      export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"

Yeah, sounds sensible!
