From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clprover: move to by-name, windows and aarch compatability
Date: Thu, 21 Nov 2024 11:16:26 +0000
Message-ID: <345647.rc1851864172@nixpkgs.nixlore.dev>
In-Reply-To: <345647.rc1851684723@nixpkgs.nixlore.dev>
References: <345647@nixpkgs.nixlore.dev> <345647.rc1851684723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345647#discussion_r1851864172
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clprover/package.nix b/pkgs/by-name/cl/clprover/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Ordered resolution based theorem prover for Coalition Logic";
> +    homepage = "https://cgi.csc.liv.ac.uk/~ullrich/CLProver++/";
> +    maintainers = with lib.maintainers; [ mgttlinger ];
> +    platforms = with lib.platforms; linux ++ windows;

The build got ever more complicated, but now works for 32-bit architectures and aarch.
