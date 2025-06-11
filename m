From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-instrument: build using GHC 9.4
Date: Wed, 11 Jun 2025 15:08:10 +0000
Message-ID: <413234.c2963205497@nixpkgs.nixlore.dev>
In-Reply-To: <413234@nixpkgs.nixlore.dev>
References: <413234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413234#issuecomment-2963205497
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant packages seem to be `elm-verify-examples` (for elmi-to-json) and `elm-coverage` (for elmi-to-json and elm-instrument).

`elm-verify-examples` seems to have moved off of `elmi-to-json` a while ago: https://github.com/stoeffel/elm-verify-examples/pull/99

`elm-coverage` doesn't seem to be maintained, but seems to be on the same versions of elm and elm-test that `elm-verify-examples` is on after that PR: https://github.com/zwilias/elm-coverage/blob/main/package.json

I can't find any other references to `elmi-to-json` in nixpkgs - so maybe we can just remove the references to it from those two `preRebuild` hooks without any further packages needed to drop?
