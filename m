From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: mkPackage: init
Date: Mon, 20 Jan 2025 07:58:38 +0000
Message-ID: <371613.c2601673126@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613#issuecomment-2601673126
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "abstraction destroying" workaround (a bit over-dramatic, but valid) is mainly here
https://github.com/NixOS/nixpkgs/blob/a90bc79d16f95b873ce942b9a3cb17ee50def454/lib/customisation.nix#L175-L177

By guessing and repeating the lower layer's overriding attributes `.overrideAttrs` and `.overrideDerivation`, it fails to use derivations/packages as an abstraction, and if the package provides alternate overriding attributes, their result won't get a `.override`.
If a user wants or needs `.override` anyway, they'd have to create their own ad hoc solution; the workaround has failed.
