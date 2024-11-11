From: "mathstlouis" <mathstlouis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testkube: init at 2.1.56
Date: Mon, 11 Nov 2024 14:01:20 +0000
Message-ID: <353751.rc1836718599@nixpkgs.nixlore.dev>
In-Reply-To: <353751.rc1835564357@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev> <353751.rc1835564357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751#discussion_r1836718599
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-X main.builtBy=nixpkgs"
> +    "-X main.commit=v${version}"
> +    "-X main.date=1970-01-01-00:00:01"
> +  ];
> +
> +  doCheck = false;
> +  subPackages = [ "cmd/kubectl-testkube" ];
> +

@Aleksanaa sorry I finally figured it out: 'kubectl-testkube version' command needs to reach out to 'https://api.github.com/repos/kubeshop/testkube/releases/latest' else it fails without displaying version. Thus I cannot use the versioncheckhook and testers.testVersion:

```
❯ nix-build --attr pkgs.testkube.passthru.tests                                       
this derivation will be built:
  /nix/store/yhly75lw5107lksdlh3yld4ykzyzn8p6-testkube-2.1.56-test-version.drv
building '/nix/store/yhly75lw5107lksdlh3yld4ykzyzn8p6-testkube-2.1.56-test-version.drv'...
kubectl-testkube version returned a non-zero exit code.

Gettong latest version (error: Get "https://api.github.com/repos/kubeshop/testkube/releases/latest": dial tcp: lookup api.github.com: no such host)
error: builder for '/nix/store/yhly75lw5107lksdlh3yld4ykzyzn8p6-testkube-2.1.56-test-version.drv' failed with exit code 1;
       last 3 log lines:
       > kubectl-testkube version returned a non-zero exit code.
       >
       > Gettong latest version (error: Get "https://api.github.com/repos/kubeshop/testkube/releases/latest": dial tcp: lookup api.github.com: no such host)
       For full logs, run 'nix log /nix/store/yhly75lw5107lksdlh3yld4ykzyzn8p6-testkube-2.1.56-test-version.drv'.
```

Do you know of a workaround for this? Thank you!
