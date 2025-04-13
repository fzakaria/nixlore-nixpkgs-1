From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extraPolicies` doesn't work on firefox-devedition-bin
Date: Sun, 13 Apr 2025 06:20:26 +0000
Message-ID: <265779.c2799756985@nixpkgs.nixlore.dev>
In-Reply-To: <265779@nixpkgs.nixlore.dev>
References: <265779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265779#issuecomment-2799756985
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The policy file in the `firefox-devedition-bin` package gets written to `$out/lib/firefox-bin-133.0b1/distribution/policies.json` instead of `$out/lib/firefox/distribution/policies.json`

I don't really understand where the `firefox-devedition-bin` package is defined because searching for it in the github repo doesn't get bring up any results but:

The issue is that libName is wrong (`firefox-bin-133.0b1`)
```nix
applicationName ? browser.binaryName or (lib.getName browser
libName ? browser.libName or applicationName, # Important for tor package or the like
```
```bash
POL_PATH="$out/lib/${libName}/distribution/policies.json"
rm -f "$POL_PATH"
cat ${policiesJson} >> "$POL_PATH"
```
I'm not really interested in the `firefox-devedition-bin` package tho.
Librewolf does not have the same issue. It appears that this

https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/networking/browsers/firefox/wrapper.nix#L504
```nix
extraPoliciesFiles=(${builtins.toString extraPoliciesFiles})
  for extraPoliciesFile in "''${extraPoliciesFiles[@]}"; do
    jq -s '.[0] * .[1]' "$POL_PATH" $extraPoliciesFile > .tmp.json
    mv .tmp.json "$POL_PATH"
  done
```
merges the files in the wrong order. The librewolf built-in settings take precedence over user-defined ones.
This can be confirmed when looking at the build outputs of

`nix-build --expr 'with import <nixpkgs> {}; librewolf.override { extraPolicies.DisableTelemetry = false; }'`
(`DisableTelemetry` stays true)

and

`nix-build --expr 'with import <nixpkgs> {}; librewolf.override { extraPolicies.test123 = true; }'`
(There is now a file policy "test123" which has the value true)

(firefox-devedition-bin)
@taku0 @lovesegfault
Please try settin gthe libName of your package to `firefox`

(librewolf)
@squalus @dominicwrege @fpletz
Please review the policy merger code in the `firefox/wrapper.nix`
