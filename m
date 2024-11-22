From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clprover: move to by-name, windows and aarch compatability
Date: Fri, 22 Nov 2024 09:02:07 +0000
Message-ID: <345647.rc1853546398@nixpkgs.nixlore.dev>
In-Reply-To: <345647.rc1852718084@nixpkgs.nixlore.dev>
References: <345647@nixpkgs.nixlore.dev> <345647.rc1852718084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345647#discussion_r1853546398
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clprover/package.nix b/pkgs/by-name/cl/clprover/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Ordered resolution based theorem prover for Coalition Logic";
> +    homepage = "https://cgi.csc.liv.ac.uk/~ullrich/CLProver++/";
> +    maintainers = with lib.maintainers; [ mgttlinger ];
> +    platforms = with lib.platforms; linux ++ windows;

That doesn't type as both `linux` and `windows` are lists of platform strings.
