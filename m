From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Thu, 25 Jan 2024 08:20:04 +0000
Message-ID: <272480.c1909635902@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1909635902
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the question for me is: Why has my install `podman1` instead of `podman0`. I didn't configure it that way. The problem should go away (for me) if it was `podman0`. Can I change that? How?

You probably hat two networks configured in podman at some point and removed the first one. This is runtime config and thus state in podman which we do not control in the NixOS module. You can create a new podman network like `podman network create podman0` and remove the other one with `podman network rm podman1`.

> I guess opening the fw could be done dynamically (via systemd? during startup?). Really not a fan of that idea though.

This would also need to be done at runtime not only at service start since at any point new interfaces can be created by the user via the CLI/API. There would need to be a service that monitors the networks managed by the podman service.
