From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-release-cli: init at 0.18.0
Date: Thu, 04 Jul 2024 16:53:39 +0000
Message-ID: <323147.rc1665917421@nixpkgs.nixlore.dev>
In-Reply-To: <323147.rc1665901580@nixpkgs.nixlore.dev>
References: <323147@nixpkgs.nixlore.dev> <323147.rc1665901580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323147#discussion_r1665917421
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "gitlab-org";
> +    repo = "release-cli";
> +    rev = "v${version}";
> +    hash = "sha256-CCSice/uMf2OfFNEpwwhX6A0wrSsC1v9XWEhAAwQRso=";
> +  };
> +
> +  vendorHash = "sha256-UwDMRsWbk8rEv2d5FssIzCLby68YZULoxd3/JGLsCQU=";
> +

Looking at the build output I see

>  Error:          "failed to create release: failed to do request: Post \"https://127.0.0.1:56138/api/v4/projects/projectID/releases\": tls: failed to verify certificate: x509: “127.0.0.1” certificate is not standards compliant" does not contain "x509: certificate signed by unknown authority"

Are the checks dependent on external services that are not running in a NixOS build?
Or is the `$NIX_SSL_CERT_FILE` possibly not found/used?
