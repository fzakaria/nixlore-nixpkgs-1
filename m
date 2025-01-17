From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.podgen: init at 1.1.0
Date: Fri, 17 Jan 2025 14:37:11 +0000
Message-ID: <371959.rc1920286870@nixpkgs.nixlore.dev>
In-Reply-To: <371959.patch.1f95d5851082@nixpkgs.nixlore.dev>
References: <371959@nixpkgs.nixlore.dev> <371959.patch.1f95d5851082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371959#discussion_r1920286870
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podgen/default.nix b/pkgs/development/python-modules/podgen/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pytz
> +    requests
> +    tinytag
> +  ];
> +
> +  pythonImportsCheck = [ "podgen" ];
> +
> +  meta = {

```suggestion
  pythonImportsCheck = [ "podgen" ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

  meta = {
```

The package seems to ship tests.
