From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Mon, 22 Jan 2024 13:03:23 +0000
Message-ID: <281858.rc1461833650@nixpkgs.nixlore.dev>
In-Reply-To: <281858.rc1460717108@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.rc1460717108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1461833650
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/40_vectors.nix b/pkgs/development/python-modules/cryptography/40_vectors.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pythonImportsCheck = [ "cryptography_vectors" ];
> +
> +  meta = with lib; {
> +    description = "Test vectors for the cryptography package";
> +    homepage = "https://cryptography.io/en/latest/development/test-vectors/";
> +    # Source: https://github.com/pyca/cryptography/tree/master/vectors;
> +    license = with licenses; [ asl20 bsd3 ];
> +    maintainers = with maintainers; [ SuperSandro2000 ];

No longer necessary since I switched to overrides instead of `.nix` copy-pasting.
