From: "satoqz" <satoqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfrog-cli: 2.56.1 -> 2.70.0, update go version
Date: Thu, 10 Oct 2024 15:29:52 +0000
Message-ID: <347746.c2405442077@nixpkgs.nixlore.dev>
In-Reply-To: <347746@nixpkgs.nixlore.dev>
References: <347746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347746#issuecomment-2405442077
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get below failure on either Linux

```
error: builder for '/nix/store/mwj4svlrlrmi1kdb21a9crnqimcq7yvv-jfrog-cli-2.70.0.drv' failed with exit code 1;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/33syk95s2j0isgpdr7m3qq65732fisyp-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > vendor/github.com/jfrog/froggit-go/vcsclient/azurerepos.go:11:2: cannot find module providing package github.com/microsoft/azure-devops-go-api/azuredevops/v7: import lookup disabled by -mod=vendor
       > vendor/github.com/jfrog/froggit-go/vcsclient/azurerepos.go:12:2: cannot find module providing package github.com/microsoft/azure-devops-go-api/azuredevops/v7/core: import lookup disabled by -mod=vendor
       > vendor/github.com/jfrog/froggit-go/vcsclient/azurerepos.go:13:2: cannot find module providing package github.com/microsoft/azure-devops-go-api/azuredevops/v7/git: import lookup disabled by -mod=vendor
       For full logs, run 'nix log /nix/store/mwj4svlrlrmi1kdb21a9crnqimcq7yvv-jfrog-cli-2.70.0.drv'.
```

Edit: Ah, it's `microsoft` vs `Microsoft`, like in e.g. https://github.com/NixOS/nixpkgs/pull/339891
