From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Mon, 21 Oct 2024 17:07:18 +0000
Message-ID: <349826.r2382747501@nixpkgs.nixlore.dev>
In-Reply-To: <349826@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#pullrequestreview-2382747501
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to remove import = [ [...] ../modules/services/networking/suricata/default.nix ] from nixos/tests/suricata.nix (in a separate commit).

WHy in a separate commit? This gives you one commit where the test doesn't evaluate.

> the description could be a bit more elaborate and more a full sentence but other than that looking good

I don't think single-word descriptions are appropriate, agreed.

---

Also, I noticed that the module has some import-from-derivation which made me build erlang while evaluating `nixos/release.nix`. Please remove that as well.

---

Also I must wonder why this got merged in this state in the first place :thinking:
