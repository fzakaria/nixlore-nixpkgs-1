From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.google-adk: init at 1.4.2
Date: Wed, 25 Jun 2025 06:49:00 +0000
Message-ID: <419611.rc2165931870@nixpkgs.nixlore.dev>
In-Reply-To: <419611.patch.042b54c1d891@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev> <419611.patch.042b54c1d891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611#discussion_r2165931870
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  pythonImportsCheck = [ "google.adk" ];
> +
> +  meta = with lib; {
> +    description = "An open-source, Python toolkit for building, evaluating, and deploying sophisticated AI agents.";
> +    homepage = "https://github.com/google/adk-python";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ RajwolChapagain ];
> +  };

```suggestion
  meta = {
    description = "An open-source, Python toolkit for building, evaluating, and deploying sophisticated AI agents.";
    homepage = "https://github.com/google/adk-python";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ RajwolChapagain ];
  };
```
`with`-ing large namespaces is no good and slows down eval time
