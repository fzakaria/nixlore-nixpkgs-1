From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: make deriv options overridable attributes
Date: Thu, 06 Jun 2024 21:42:51 +0000
Message-ID: <317746.c2153454209@nixpkgs.nixlore.dev>
In-Reply-To: <317746@nixpkgs.nixlore.dev>
References: <317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317746#issuecomment-2153454209
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm - I would put the options in passthru - this is how the Emacs package does it for checking "withNativeCompilation".

Interesting. Any particular reason? Passthru isn't available to the actual derivation in the end which makes sense for non-fundamental types but I'm curious what the motivation is for putting regular flags on passthru. Maybe I'm personally a bit too jaded by the emacs derivation to take much stock in it as prior art 😂 I looked around at other derivations but I have a feeling it's quite haphazard across the board.

> Values inside it are not passed to the builder, so you can change them without triggering a rebuild. 

-- https://nixos.org/manual/nixpkgs/stable/#var-stdenv-passthru

Feels like we want the opposite for these values, right? Definitely trigger a rebuild--that's kinda the point. Fundamentally different derivation.
