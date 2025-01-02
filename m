From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `nixos-render-docs`: Support explicit anchors in markdown for optional compatibility with the HTML renderer
Date: Thu, 02 Jan 2025 20:50:26 +0000
Message-ID: <370352.c2568361237@nixpkgs.nixlore.dev>
In-Reply-To: <370352@nixpkgs.nixlore.dev>
References: <370352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370352#issuecomment-2568361237
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [filtering prefixes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py#L117)

That seems to be an ad hoc pattern for the pragmatic purpose of not applying the tool to option docs. Applying it to option docs seems valid, although I suppose it might not be able to perform replacements and such.
So I think they're related, but not _really_ interacting.

> if it hits Nixpkgs/NixOS

These use the HTML options renderer, which already has a configurable prefix. This PR only targets the CommonMark / Markdown renderer, which didn't have that yet.

(also I'd be happy to split the anchor prefix part into a separate PR. It's not critical - I only added it to have parity with the HTML renderer)
