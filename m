From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Sun, 03 Dec 2023 13:21:43 +0000
Message-ID: <268055.rc1413078588@nixpkgs.nixlore.dev>
In-Reply-To: <268055.rc1413063128@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev> <268055.rc1413063128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1413078588
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/when/package.nix b/pkgs/by-name/wh/when/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "when";
> +  version = "1.1.46";
> +
> +  src = fetchFromBitbucket {
> +    owner = "ben-crowell";
> +    repo = "when";
> +    rev = "a57ccbdf1d30e28a43a4bc5c68c37c171bb649ab";

Ah, I hadn't checked whether there was a tagged release when reviewing, my bad.

Instead of a `let ... in` I would suggest the `mkDerivation (finalAttrs: { ... })` idiom). I'm on mobile so it's hard to link to/write a suggestion. But please look it up in the nixpkgs manual.
