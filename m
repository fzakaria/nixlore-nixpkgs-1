From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: goModules using go workspaces with Go >= 1.22
Date: Fri, 29 Mar 2024 08:52:35 +0000
Message-ID: <299096.c2026898530@nixpkgs.nixlore.dev>
In-Reply-To: <299096@nixpkgs.nixlore.dev>
References: <299096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299096#issuecomment-2026898530
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>  passing GOWORK=off to the goModules derivation
>
> Very strongly suggest doing this.

I can test this over the weekend, but can I ask why this is the preferred option?
My concern is that we're ignoring `go.work` despite the upstream projects clearly intending to build with Go workspaces by providing that file. Now that it's become easier to vendor workspace dependencies with `go work vendor`, shouldn't we start supporting it in `buildGoModule`?

See also #291409 where it overrides the vendor command to `go work vendor`, referencing [this upstream comment](https://github.com/mattermost/mattermost/issues/26221#issuecomment-1945351597) saying they don't support `go mod vendor`.
