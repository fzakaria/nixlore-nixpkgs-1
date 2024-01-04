From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Thu, 04 Jan 2024 16:18:17 +0000
Message-ID: <277642.rc1441972148@nixpkgs.nixlore.dev>
In-Reply-To: <277642.patch.5aad97fcff41@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.patch.5aad97fcff41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1441972148
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
> @@ -30,6 +30,7 @@
>  .Op Fl -build-host Va host
>  .Op Fl -target-host Va host
>  .Op Fl -use-remote-sudo
> +.Op Fl -use-remote-sudo-always

If we really need a new behavior (do we?), maybe fix the inconsistency of "remote" vs "target"?
Not sure I like "target" because of cross compilation terminology, but target does become less relevant to users as compilers and their Nix expressions improve. "Remote" isn't great either, because both machines may be equally remote, as demonstrated by the test.
Also if you have an office with NixOS machines and you make the on site server responsible for deploying updates, arguably the deployer is more remote.

So I think I prefer target?

```suggestion
.Op Fl -target-use-sudo
```

Using `target` as a prefix reinforces nice grouping, and helps with discovery through shell completions.
