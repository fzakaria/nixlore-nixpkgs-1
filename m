From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: Fix race condition with AMD GPU driver on boot
Date: Mon, 14 Sep 2026 18:55:09 +0000
Message-ID: <422355.c5669070413@nixpkgs.nixlore.dev>
In-Reply-To: <422355@nixpkgs.nixlore.dev>
References: <422355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422355#issuecomment-5669070413
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that loading `amdgpu` doesn't actually block until it finishes device discovery. In that case, you'd just have to order the service after the relevant device unit, e.g. `/dev/dri/renderD128` with `after = [ "dev-dri-renderD128.device" ];`
