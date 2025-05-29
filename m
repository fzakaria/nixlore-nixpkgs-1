From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfox: init at 0.6.10
Date: Thu, 29 May 2025 05:51:44 +0000
Message-ID: <411917.rc2113257259@nixpkgs.nixlore.dev>
In-Reply-To: <411917.patch.89f3632a848c@nixpkgs.nixlore.dev>
References: <411917@nixpkgs.nixlore.dev> <411917.patch.89f3632a848c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411917#discussion_r2113257259
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vf/vfox/package.nix b/pkgs/by-name/vf/vfox/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-bH7rHhjmfXCOAv+K0HDyPAi+ZBfLllsGyhLSo8rpcl4=";
> +  };
> +
> +  vendorHash = "sha256-TmWhzjjv+DkFHV4kEKpVYgQpI0Vl4aYvKR9QVpawrYA=";
> +
> +  # timeout
> +  doCheck = false;

```suggestion
  preCheck = ''
    export CI=1
  '';
```

test case timed out requires user interaction and upstream skip this, by setting CI env var to achieve this.

https://github.com/version-fox/vfox/blob/2f8ac694343ed39d50889c6e95898e31e9ca3442/internal/printer/select_test.go#L25-L28
