From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Fri, 08 Mar 2024 06:32:52 +0000
Message-ID: <292144.rc1517220027@nixpkgs.nixlore.dev>
In-Reply-To: <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1517220027
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      * Asserting operators react (or not) the way they should
> +    '';
> +    homepage = "https://kyverno.github.io/chainsaw/";
> +    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    mainProgram = "chainsaw";
> +    maintainers = with maintainers; [ Sanskarzz ];
> +  };

[People have recommended/asked](https://github.com/NixOS/nixpkgs/pull/293722#discussion_r1515143865) to remove `with lib;` from `meta` and keys are sorted alphabetically:

```suggestion
  meta = {
    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${version}";
    description = "Declarative approach to test Kubernetes operators and controllers";
    homepage = "https://kyverno.github.io/chainsaw/";
    license = lib.licenses.asl20;
    longDescription = ''
      Chainsaw is meant to test Kubernetes operators work as expected by running a sequence of test steps for:
      * Creating resources
      * Asserting operators react (or not) the way they should
    '';
    mainProgram = "chainsaw";
    maintainers = with lib.maintainers; [ Sanskarzz ];
  };
```
