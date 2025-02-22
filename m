From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 01:41:58 +0000
Message-ID: <383282.rc1966381016@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965581774@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965581774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966381016
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -189,6 +269,45 @@ in
> [...]
> +            !(builtins.hasAttr "hosts" h2oConfig)
> +            || builtins.all (
> +              host:
> +              let
> +                hasKeyPlusCert = attrs: (attrs.key-file or "") != "" && (attrs.certificate-file or "") != "";
> +              in
> +              # TLS not used
> +              (lib.attrByPath [ "listen" "ssl" ] null host == null)

I don’t think so. You can have the path but the value is null. 

```console
nix-repl> !(lib.hasAttrByPath [ "a" "b" ] { a = { b = null; }; })
false

nix-repl> lib.attrByPath [ "a" "b" ] null { a = { b = null; }; } == null
true
```

We need it to pass if "ssl" is missing *or* if the value is `null`. This code catches both cases.
