From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: go-neb: it's been discontinued
Date: Wed, 18 Sep 2024 00:41:56 +0000
Message-ID: <342663.c2357263510@nixpkgs.nixlore.dev>
In-Reply-To: <342663@nixpkgs.nixlore.dev>
References: <342663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342663#issuecomment-2357263510
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, im also still looking into alternatives exactly for those notifcations and will have to migrate one deployment. :sweat_smile:

There is [matrix-hook](https://github.com/pinpox/matrix-hook) ([nixpkgs](https://github.com/NixOS/nixpkgs/blob/95865f4ea75d70bdcb2a3733c58b7fc564cb87be/pkgs/by-name/ma/matrix-hook/package.nix)) as seen in [nix-community/infra](https://github.com/nix-community/infra/blob/1bbe18abd8e04053bf14ddfacd78653c14227f10/modules/nixos/monitoring/matrix-hook.nix#L14-L36). It has fewer dependencies but it also doen't look too actively developed (the dependencies are around a year old (the last go-neb bump was ~two years ago so it's at least a bit newer)).


Then there is the in the discontinuation announcement mentioned [matrix-hookshot](https://github.com/matrix-org/matrix-hookshot) ([nixpkgs](https://github.com/NixOS/nixpkgs/blob/1b8c065923d84726d8c9bbbdf7842fad9e05aab1/pkgs/servers/matrix-synapse/matrix-hookshot/default.nix)). It covers more of what go-neb does/did and apparently also has [some support for alertmanager](https://github.com/matrix-org/matrix-hookshot/blob/2763801d1b677a5a66ee5f1a3b822772c50fce11/contrib/jsTransformationFunctions/alertmanager.js). Edit: Looking at it closer i'm not really a fan of the hardcoded format of the message.

Don't know if there are other alternatives.
