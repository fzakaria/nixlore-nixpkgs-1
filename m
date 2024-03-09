From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writers.writeYAML: `json2yaml` is compeletely broken
Date: Sat, 09 Mar 2024 03:11:45 +0000
Message-ID: <294097.c1986708734@nixpkgs.nixlore.dev>
In-Reply-To: <294097@nixpkgs.nixlore.dev>
References: <294097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294097#issuecomment-1986708734
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what it was used for generally, but I was using it for base16.nix. It has its own custom parser written in Nix that can only parse a small subset of YAML (to avoid IFD).

But I realized that the issue is actually incompatibility between the `1.1` and `1.2` spec, and it's more of a `yq` problem more than anything. `yq` (and `json2yaml`) outputs yaml with the `1.1` spec, but `yq` parses yaml input with the `1.2` spec, which is why the conversion happens. The work around is to use `--yaml-output-grammar-version 1.2` (there's no equivalent for inputs).

I think I'll close this for now, because this is probably a *really* niche issue. Feel free to leave a comment if anyone wants this reopened.
