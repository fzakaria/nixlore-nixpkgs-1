From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Wed, 06 Dec 2023 19:21:35 +0000
Message-ID: <272480.c1843548044@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1843548044
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can confirm network in containers is not working after upgrade to 23.11, the issue also occurs with `virtualisation.oci-containers.backend = "docker"`

update: `virtualisation.oci-containers.containers.<name>.extraOptions = [ "--network=host" ]` fixes the issue, however that means that portmapping will not work anymore.
