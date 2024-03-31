From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Sun, 31 Mar 2024 16:10:50 +0000
Message-ID: <300343.c2028809431@nixpkgs.nixlore.dev>
In-Reply-To: <300343@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#issuecomment-2028809431
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also interested in a backport to 23.11, but also unsure how to do it. Anyways pinging the existing maintainer @illdefined.

Maybe for the backport set the default value of the two new required parameters to the previous default values (roughly `Pleroma.Upload.base_url = mkDefault "${Pleroma.Web.Endpoint.url}/media/"` and `":media_proxy.base_url = mkDefault Pleroma.Web.Endpoint.url`).

And for unstable make them required or emit a warning, but set them to the above defaults.

The ofborg check can be fixed by changing the license back from `agpl3` to `agpl3Only`.
