From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `nixos-render-docs`: Support explicit anchors in markdown for optional compatibility with the HTML renderer
Date: Thu, 02 Jan 2025 20:22:24 +0000
Message-ID: <370352.r2528167766@nixpkgs.nixlore.dev>
In-Reply-To: <370352@nixpkgs.nixlore.dev>
References: <370352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370352#pullrequestreview-2528167766
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a possible interaction with @GetPsyched's recent work on redirects handling, where we're [filtering prefixes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py#L117):
1. We may want to pass through the prefix to that filter.
2. We could run into trouble with the filtering in cases where we don't add prefixes; but that seems to be a problem for downstream use cases, or if it hits Nixpkgs/NixOS we'd have to address it in an integrated fashion.
