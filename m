From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: goModules using go workspaces with Go >= 1.22
Date: Tue, 26 Mar 2024 09:01:00 +0000
Message-ID: <299096.c2019869392@nixpkgs.nixlore.dev>
In-Reply-To: <299096@nixpkgs.nixlore.dev>
References: <299096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299096#issuecomment-2019869392
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think possible solutions include
1. passing `GOWORK=off` to the goModules derivation
2. not setting `GOWORK=off`, and using proxyVendor
3. not setting `GOWORK=off`, and using `go work vendor`, added in 1.22

Things I noticed when testing w/ talosctl
- vendoring w/ `GOWORK=off` (option 1) results in replaced modules in the talos repository appearing in the vendor directory
  - Ideally this should not be vendored, and it should be using `$src/pkg/machinery/...`, and not `vendor/github.com/siderolabs/talos/pkg/machinery/...`, 
- proxyVendor (option 2) results in a much larger goModules package, ~100MiB vs 500MiB. Unsure as to exactly why.
- `go work vendor` (option 3) results in vendoring the packages used by eg. the modules in `hack/` which are not actually required when building the main module.
