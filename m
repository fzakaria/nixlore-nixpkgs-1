From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitea cannot amend top-level ini values
Date: Mon, 25 Dec 2023 10:40:51 +0000
Message-ID: <276577.c1868920623@nixpkgs.nixlore.dev>
In-Reply-To: <276577@nixpkgs.nixlore.dev>
References: <276577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276577#issuecomment-1868920623
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The entire section in the upstream documentation reads to me as if all of these keys need to be placed below [service]. Is that wrong?

They need to be placed in app.ini but not under service.

https://github.com/go-gitea/gitea/commit/64c3d55de7f3a46b4b73a119f11b2d337ca4eaa6

* `!setting.Service.EnableReverseProxyEmail`

versus

* `req.Header.Get(setting.ReverseProxyAuthEmail)`

eg: under the comment block for "General settings" [here](https://github.com/go-gitea/gitea/blob/main/custom/conf/app.example.ini)
