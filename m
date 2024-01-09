From: "leroycep" <leroycep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glauth: init at 2.3.0
Date: Tue, 09 Jan 2024 04:33:53 +0000
Message-ID: <265471.c1882398206@nixpkgs.nixlore.dev>
In-Reply-To: <265471@nixpkgs.nixlore.dev>
References: <265471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265471#issuecomment-1882398206
X-GitHub-Login: leroycep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just leaving a note here for posterity:

I've used this glauth package definition to get a service up and running, however, the sql database backed `datastores` don't work. This is because [they are go plugins](https://github.com/glauth/glauth/tree/master/v2/pkg/plugins), using [go's built-in plugin system](https://pkg.go.dev/plugin@go1.21.5).

Some of the changes that would need to be made:
- Set `fetchSubmodules = true`
- Tell `buildGoModule` that there are extra binaries to build under `v2/pkg/plugins`
- Tell `buildGoModule` to use `build-mode plugin`
