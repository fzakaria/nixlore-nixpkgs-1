From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Thu, 12 Jun 2025 22:28:25 +0000
Message-ID: <373273.c2968324876@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2968324876
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things work if `dri_gbm.so` is, in fact, in `/run/opengl-drivers/...` -- so the issue here is _something_ hard-codes the path into `libgbm` -- I checked, and `strings` does find a hard-coded `/run/opengl-drivers/...` string in `libgbm.so`.

Edit: nevermind, seems like setting `GBM_BACKENDS_PATH` is the actual answer here. Which nixGL unfortunately doesn't.
