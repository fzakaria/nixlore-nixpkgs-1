From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 11 Dec 2026 17:19:05 +0000
Message-ID: <579760.rc4891249337@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4722837309@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4722837309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4891249337
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/types.nix b/lib/services/types.nix
> @@ -0,0 +1,27 @@
> [...]
> +    This is the same idiom as nixops4's resource reference type, which checks
> +    for its `absoluteMemberPath` option.
> +  */
> +  modularServiceReference = mkOptionType {
> +    name = "modular-service-reference";
> +    description = "modular service reference";
> +    descriptionClass = "noun";
> +    check = value: value ? absoluteServicePath;

It's declared in `lib/services/sub-services.nix`, so we can expect every integration to provide this; not just systemd.



> kind of `_type = "service"`

That's what we have at the moment, but since `_type` doesn't support hierarchies we'll actually get rid of that.
