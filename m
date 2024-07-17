From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mini-RFC: Tagging GNOME collection for updating purposes
Date: Wed, 17 Jul 2024 22:09:41 +0000
Message-ID: <327572.c2234428138@nixpkgs.nixlore.dev>
In-Reply-To: <327572@nixpkgs.nixlore.dev>
References: <327572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327572#issuecomment-2234428138
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose we add `passthru.updateCollections` attribute, which will contain a list of strings. For our use case, we would use the values `"gnome"` and `"staging"`.

Maybe the belonging to the `"gnome"` collection is trivial to figure out, since the predicate you quoted already checks whether `updateScript.name == "gnome-update-script"`. I think therefor that the only real information that would be so nice to have encoded in the expressions is whether a derivation change should go through staging or not. Hence I suggest a much simpler interface:

```nix
passthru = {
  updateScript = gnome.updateScript {
    packageName = "...";
    attrPath = "...";
  };
  updateTargetBranch = "staging";
};
```

It'd also be very useful for users that run their own update scripts.
