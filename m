From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Thu, 27 Feb 2025 13:05:27 +0000
Message-ID: <375328.rc1973546593@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1923298950@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1923298950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1973546593
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    mkdir $out
> +    cp -r $src/{index.html,src,xrsh.ico,xrsh.svg} $out/.
> +  '';
> +
> +  meta = with lib; {
> +    description = "XR shell which runs a linux ISO in WebXR";
> +    license = "GPL3";

You've replaced "GPL3", which is ambiguous whether it's [Only](https://spdx.org/licenses/GPL-3.0-only.html) or [Plus/or later](https://spdx.org/licenses/GPL-3.0-or-later.html), with `lib.licenses.gpl3Plus`. There is seemingly no clarification in your actual source code if the Plus case applies to your code/project. Maybe I just missed it though, I gave up when I tried to read through some of the huge [generated?] documents checked into the repo.

The `LICENSE` expects you, as the code author, to [clarify](https://codeberg.org/xrsh/xrsh/src/commit/435ac2fc51d5966a86607bb5ede3661a210157d4/LICENSE#L570-L577) (ideally in your actual code files, [as the `How to Apply These Terms to Your New Programs` section suggests](https://codeberg.org/xrsh/xrsh/src/commit/435ac2fc51d5966a86607bb5ede3661a210157d4/LICENSE#L623-L648)) if the `or (at your option) any later version` applies to your code or not, and thus if it is Only or Plus.

As is, I would assume that your code is `gpl3Only` and not `gpl3Plus`. Not asking you to change anything here if you say that `Plus` is correct, but maybe something worth clarifying in your project if that's the case. If it's not clarified anywhere, then a clarification of the license. If it *is* clarified somewhere and I just missed it, maybe putting it at an easier-to-find location?
