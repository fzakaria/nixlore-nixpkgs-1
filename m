From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osc: init at 0.4.7
Date: Fri, 28 Feb 2025 21:18:59 +0000
Message-ID: <380765.rc1976019947@nixpkgs.nixlore.dev>
In-Reply-To: <380765.patch.4f81f4ebebc8@nixpkgs.nixlore.dev>
References: <380765@nixpkgs.nixlore.dev> <380765.patch.4f81f4ebebc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380765#discussion_r1976019947
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osc/package.nix b/pkgs/by-name/os/osc/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "theimpostor";
> +    repo = "osc";
> +    tag = "v${version}";
> +    hash = "sha256-MfEBbYT99tEtlOMmdl3iq2d07KYsN1tu5tDRFW3676g=";
> +  };
> +

nit:

```suggestion

  src = fetchFromGitHub {
    owner = "theimpostor";
    repo = "osc";
    tag = "v${version}";
    hash = "sha256-MfEBbYT99tEtlOMmdl3iq2d07KYsN1tu5tDRFW3676g=";
  };

  vendorHash = "sha256-POtQWIjPObsfa3YZ1dLZgedZFUcc4HeTWjU20AucoKc=";
  
```

Convention is top have the vendorHash below src.
