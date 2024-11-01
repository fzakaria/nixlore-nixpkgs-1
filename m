From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.Ordinal: init at 0.5.3
Date: Fri, 01 Nov 2024 11:28:51 +0000
Message-ID: <334904.rc1825720081@nixpkgs.nixlore.dev>
In-Reply-To: <334904.patch.096986f8d878@nixpkgs.nixlore.dev>
References: <334904@nixpkgs.nixlore.dev> <334904.patch.096986f8d878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334904#discussion_r1825720081
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/Ordinal/default.nix b/pkgs/development/coq-modules/Ordinal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installPhase = ''
> +    make -f Makefile.coq COQMF_COQLIB=$out/lib/coq/${coq.coq-version}/ install
> +  '';
> +  meta = with lib; {
> +    homepage = "https://github.com/snu-sf/Ordinal";
> +    description = "Ordinal Numbers in Coq";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ damhiya ];

```suggestion
  meta = {
    homepage = "https://github.com/snu-sf/Ordinal";
    description = "Ordinal Numbers in Coq";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ damhiya ];
```
