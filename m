From: "C0Florent" <C0Florent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart: documentation is incorrect about upstream options
Date: Fri, 14 Mar 2025 10:33:44 +0000
Message-ID: <389478.c2724277364@nixpkgs.nixlore.dev>
In-Reply-To: <389478@nixpkgs.nixlore.dev>
References: <389478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389478#issuecomment-2724277364
X-GitHub-Login: C0Florent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: It's not enough to change it. I get `error: evaluation aborted with the following error message: 'generators.mkValueStringDefault: lists not supported:`. So there is more work needed to be in accordance with upstream.

What about if you add the following change too?
https://github.com/NixOS/nixpkgs/blob/ef00cc48803d9f718f44bde8fe6c1b07cf1a8fe9/nixos/modules/system/boot/systemd/repart.nix#L13

```diff
-  format = pkgs.formats.ini { };
+  format = pkgs.formats.ini { listsAsDuplicateKeys = true; };
```
