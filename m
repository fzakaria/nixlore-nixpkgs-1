From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pybibget: init at 0.1.0
Date: Mon, 08 Apr 2024 15:33:02 +0000
Message-ID: <300039.rc1556048255@nixpkgs.nixlore.dev>
In-Reply-To: <300039.patch.0f285b40021e@nixpkgs.nixlore.dev>
References: <300039@nixpkgs.nixlore.dev> <300039.patch.0f285b40021e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300039#discussion_r1556048255
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pybibget/package.nix b/pkgs/by-name/py/pybibget/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  #checkInputs = [ pytestCheckHook ];
> +  #pythonImportsCheck = [ "pybibget" ];
> +
> +  meta = with lib; {
> +    description = "Command line utility to automatically retrieve BibTeX citations from MathSciNet, arXiv, PubMed and doi.org";
> +    homepage = "https://github.com/wirhabenzeit/pybibget";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vasissualiyp ];

```suggestion
  meta = {
    description = "Command line utility to automatically retrieve BibTeX citations from MathSciNet, arXiv, PubMed and doi.org";
    homepage = "https://github.com/wirhabenzeit/pybibget";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ vasissualiyp ];
```

Tracking issue: #292468
Any uses of `lib` are better "pushed down"
