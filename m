From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart-mail: module and test fixes for v0.6.0
Date: Wed, 15 May 2024 11:06:48 +0000
Message-ID: <311766.rc1601426569@nixpkgs.nixlore.dev>
In-Reply-To: <311766.rc1600816294@nixpkgs.nixlore.dev>
References: <311766@nixpkgs.nixlore.dev> <311766.rc1600816294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311766#discussion_r1601426569
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stalwart-mail.nix b/nixos/tests/stalwart-mail.nix
> @@ -40,12 +40,14 @@ in import ./make-test-python.nix ({ lib, ... }: {
> [...]
> -        session.rcpt.directory = "in-memory";
> -        queue.outbound.next-hop = [ "local" ];
> +        session.auth.mechanisms = "[plain]";
> +        session.auth.directory = "'in-memory'";
> +        storage.directory = "in-memory";
> +
> +        session.rcpt.directory = "'in-memory'";
> +        queue.outbound.next-hop = "'local'";

Agreed, it's ugly.
I'd prefer fixing only the test first to have a clean base for the ongoing work that is currently being proposed for the module (for compat with newer versions).
