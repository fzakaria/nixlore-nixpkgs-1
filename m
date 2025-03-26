From: "SapuSeven" <SapuSeven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kicad-unstable
Date: Wed, 26 Mar 2025 21:38:29 +0000
Message-ID: <335003.c2755803376@nixpkgs.nixlore.dev>
In-Reply-To: <335003@nixpkgs.nixlore.dev>
References: <335003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335003#issuecomment-2755803376
X-GitHub-Login: SapuSeven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a Nix expert, but I found a workaround for this error:
```
error: expected a Boolean but found a set: { _type = "pkgs"; AAAAAASomeThingsFailToEvaluate = «thunk»; AMB-plugins = «thunk»; ArchiSteamFarm = «thunk»; AusweisApp2 = «thunk»; BeatSaberModManager = «thunk»; CHOWTapeModel = «thunk»; ChowCentaur = «thunk»; ChowKick = «thunk»; ChowPhaser = «thunk»; «21563 attributes elided» }
```

It seems that `stable` is getting assigned somewhere else to a set as seen in the error message.
No idea why, but you can manually override it:
```
pkgs.kicad.override {
  stable = true;
};
```

Edit: After further testing, it seems that for this error, `kicad-unstable` already overrides `stable` and thus can be used as-is.
I am now using a simple overlay for `kicad` stable:
```
kicad = (prev.kicad.override {
  stable = true;
});
```
