From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sat, 17 May 2025 12:41:47 +0000
Message-ID: <407904.rc2094113594@nixpkgs.nixlore.dev>
In-Reply-To: <407904.patch.62b67805d444@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev> <407904.patch.62b67805d444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#discussion_r2094113594
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/mk-stub.nix b/pkgs/os-specific/darwin/apple-sdk/mk-stub.nix
> @@ -1,14 +1,26 @@
> [...]
> +in
> +msg: version: pname:
> +lib.warnOnInstantiate
> +  (
> +    if builtins.isString msg then
> +      "${msg}.${pname}: ${common}"
> +    else
> +      "${msg.prefix}.${pname}: ${common} ${msg.suffix}"

This is just for “Add `apple-sdk_12` to build inputs instead to use the macOS 12 SDK.”, right? I think we can skip the complexity here: the migration instructions tell you how to use the new SDK pattern, and few people will be using the macOS 12 SDK with the old pattern to begin with anyway. (But you did already implement it, so it’s fine if you don’t want to touch it again.)

(The reason I used a different message that omits “these stubs do nothing” was because I was worried people would just remove them without reading further and still hope to get the macOS 12 SDK. But I don’t think it’s a big deal, if we are always prepending that prefix anyway.)
