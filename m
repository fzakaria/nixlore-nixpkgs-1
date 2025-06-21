From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: 5.5.1 breaks cdi
Date: Sat, 21 Jun 2025 13:22:55 +0000
Message-ID: <417312.c2993582554@nixpkgs.nixlore.dev>
In-Reply-To: <417312@nixpkgs.nixlore.dev>
References: <417312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417312#issuecomment-2993582554
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked for me as a workaround: ```podman --cdi-spec-dir=/run/cdi run --device nvidia.com/gpu=all ...```

I think the problem is that podman doesn't look at /run/cdi by default (anymore?). There should be a config option that we can set in containers.conf
