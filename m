From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 07 Jul 2025 11:03:33 +0000
Message-ID: <422272.c3044516586@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3044516586
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing to consider here is `either module (listOf module)` such as `services.tor.settings.TransPort`, which really should generate option documentation for both the direct sub-options and the listOf sub-options, e.g. both `services.tor.settings.TransPort.IsolateClientAddr` and `services.tor.settings.TransPort.*.IsolateClientAddr`. But right now this can't happen because even though `listOf` adds `"*"` to the `prefix`, this isn't reflected in the returned attrset, so there's no way to merge the sub-options from the `module` and the `listOf module`, unless I want to change `either` to return something like `{ left = t1.getSubOptions prefix; right = t2.getSubOptions prefix; }` and that has negative consequences for `nixos-option`.

With that context, we could consider changing `listOf` and `attrsOf` to put the placeholder into the returned attrset, e.g. having `listOf` return `{ "*" = elemType.getSubOptions (prefix ++ [ "*" ]); }`. That way this can be merged with the non-list version of the same module. The downside is `nixos-option` would have to be updated to expect this.
