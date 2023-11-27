From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Mon, 27 Nov 2023 17:23:10 +0000
Message-ID: <267696.c1828291987@nixpkgs.nixlore.dev>
In-Reply-To: <267696@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#issuecomment-1828291987
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the following error when I try to build it:
> 
> ```
> error: builder for '/nix/store/8zvg4b5rpkpkgp06i5fhgdfps7fv40q1-eigenlayer-cli-0.4.3-go-modules.drv' failed with exit code 1;
>        last 10 log lines:
>        >        github.com/NethermindEth/eigenlayer/internal/docker/mocks: no required module provides package github.com/NethermindEth/eigenlayer/internal/docker/mocks; to add it:
>        >   go get github.com/NethermindEth/eigenlayer/internal/docker/mocks
>        > go: github.com/NethermindEth/eigenlayer/pkg/daemon tested by
>        >         github.com/NethermindEth/eigenlayer/pkg/daemon.test imports
>        >    github.com/NethermindEth/eigenlayer/pkg/daemon/mocks: no required module provides package github.com/NethermindEth/eigenlayer/pkg/daemon/mocks; to add it:
>        >     go get github.com/NethermindEth/eigenlayer/pkg/daemon/mocks
>        > go: github.com/NethermindEth/eigenlayer/pkg/monitoring tested by
>        >  github.com/NethermindEth/eigenlayer/pkg/monitoring.test imports
>        >        github.com/NethermindEth/eigenlayer/pkg/monitoring/mocks: no required module provides package github.com/NethermindEth/eigenlayer/pkg/monitoring/mocks; to add it:
>        >     go get github.com/NethermindEth/eigenlayer/pkg/monitoring/mocks
>        For full logs, run 'nix log /nix/store/8zvg4b5rpkpkgp06i5fhgdfps7fv40q1-eigenlayer-cli-0.4.3-go-modules.drv'.
> error: 1 dependencies of derivation '/nix/store/f28lcjzxksmy7xgg6isf9cpn6cs01rfc-eigenlayer-cli-0.4.3.drv' failed to build
> ```

Very interesting. I found out it happened because I previously added `mockgen` and `go generate` for the package (and for vendored modules too) so they were successfully built, but the original packet can't pass the tests with `mockgen`. So I remove it, but I left the vendor hash as is.

Seems like I fixed the building of go-modules (dunno, but setting `doChecks=false` for `overrideModAttrs` doesn't work) with some overrides.
