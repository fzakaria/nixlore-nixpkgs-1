From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: kubelet.extraConfig should be `attrsOf json.type`
Date: Thu, 02 Jan 2025 19:01:40 +0000
Message-ID: <366592.c2568233610@nixpkgs.nixlore.dev>
In-Reply-To: <366592@nixpkgs.nixlore.dev>
References: <366592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366592#issuecomment-2568233610
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the type to be `type = attrsOf ((pkgs.formats.json { }).type);`.

I checked that the docs still look fine.  The option is described as having type "Type: attribute set of (JSON value)".

I deployed a node with these changes and it seems to have started fine.

I re-ran `nix-build -A nixosTests.kubernetes.rbac-multi-node` successfully.
