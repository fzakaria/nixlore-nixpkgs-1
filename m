From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sigstore,tuf: update to fix sigstore build
Date: Sat, 10 May 2025 11:40:33 +0000
Message-ID: <405679.rc2083120749@nixpkgs.nixlore.dev>
In-Reply-To: <405679.rc2083081154@nixpkgs.nixlore.dev>
References: <405679@nixpkgs.nixlore.dev> <405679.rc2083081154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405679#discussion_r2083120749
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix b/pkgs/development/python-modules/sigstore-protobuf-specs/default.nix
> @@ -10,15 +10,15 @@
>  
>  buildPythonPackage rec {
>    pname = "sigstore-protobuf-specs";
> -  version = "0.4.0";
> +  version = "0.3.2";

Yes, it breaks with this error, that's how it was broken on master as well:

```
error: builder for '/nix/store/2y3989r1rb136jx37y9l95r8s1yry418-python3.13-sigstore-protobuf-specs-0.4.0.drv' failed with exit code 1;
       last 3 log lines:
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for sigstore_protobuf_specs-0.4.0-py3-none-any.whl
       >   - betterproto==2.0.0b7 not satisfied by version 2.0.0b6
       For full logs, run:
         nix log /nix/store/2y3989r1rb136jx37y9l95r8s1yry418-python3.13-sigstore-protobuf-specs-0.4.0.drv
error: 1 dependencies of derivation '/nix/store/qd7rs2944z3f49fbk7ffw568pdqa108g-python3.13-sigstore-python-3.6.2.drv' failed to build
```
But the actual fix is satisfying this:
https://github.com/sigstore/sigstore-python/blob/v3.6.2/pyproject.toml#L41

It broke exactly like this at least once before:
https://github.com/NixOS/nixpkgs/pull/391693

Which is why I thought it would be a good idea to not auto-update that package anymore:
2d61a6f2a6df2c95550d27a203374f98362f2b6a
